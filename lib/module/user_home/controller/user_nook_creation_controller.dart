import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nook_by_the_deccan_forum/data/models/nook/nook_model.dart';
import 'package:nook_by_the_deccan_forum/data/models/nook_user_model/nook_user_model.dart';
import 'package:nook_by_the_deccan_forum/data/models/user/user_model.dart';
import 'package:nook_by_the_deccan_forum/routes/app_routes.dart';

class UserNookCreationController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final FirebaseAuth auth = FirebaseAuth.instance;
  final FirebaseFirestore db = FirebaseFirestore.instance;

  late final TextEditingController nookNameController;
  late final TextEditingController nookDescriptionController;

  RxBool isNookCreating = false.obs;
  final isImageUploadedLocally = false.obs;
  final isImageUploadingToFirebase = false.obs;
  final selectedImage = Rxn<String>();

  // Changed from Rxn<File>() to File?
  File? uploadImage;

  @override
  void onInit() {
    nookNameController = TextEditingController();
    nookDescriptionController = TextEditingController();
    super.onInit();
  }

  @override
  void onClose() {
    nookNameController.dispose();
    nookDescriptionController.dispose();
    super.onClose();
  }

  Future<UserProfileModel> getUserDetails() async {
    final userId = auth.currentUser!.uid;
    final doc = await db.collection('users').doc(userId).get();
    return UserProfileModel.fromMap(doc.data() as Map<String, dynamic>);
  }

  Future<bool> performBatchWrite() async {
    isNookCreating.value = true;
    try {
      final userId = auth.currentUser!.uid;
      final userModel = await getUserDetails();
      final imageUrl = await uploadImageToFirebase();
      final docRef = db.collection('nook').doc(); // new nook ID
      final now = DateTime.now();
      final batch = db.batch();

      final newNook = NookModel(
        bannedUserList: [],
        warnedUserList: [],
        docID: docRef.id,
        nookProfileImage: imageUrl,
        nookName: nookNameController.text.trim(),
        nookImage: "", // Add upload logic later
        nookDescription: nookDescriptionController.text.trim(),
        location: "", // Update with actual location if needed
        createdBy: userId,
        timeOfCreation: now,
        manager: [userId],
        users: [userId],
        industryProfessionals: [],
        paymentAccountID: "",
        emailInvitations: [],
        joinRequests: [],
      );

      final participantRef = db
          .collection('nook')
          .doc(docRef.id)
          .collection('participants')
          .doc(userId);

      batch.set(docRef, newNook.toMap());

      final nookUser = NookUserModel(
        docID: userId,
        nookID: docRef.id,
        nookName: nookNameController.text.trim(),
        nookAdminUID: userId,
        userUID: userId,
        userEmail: userModel.emailId ?? "",
        userName:
            "${userModel.firstName ?? ''} ${userModel.lastName ?? ''}".trim(),
        userimage: userModel.userImageURL ?? "",
        isNookAdmin: true,
        isNookManager: true,
        isProfessionalUser: false,
        isBlockedUser: false,
        isWarnedUser: false,
        isStaff: false,
        timeOfJoin: now,
      );

      batch.set(participantRef, nookUser.toMap());

      await batch.commit();

      Fluttertoast.showToast(
        msg: "Nook Creation sucess",
        backgroundColor: Colors.black,
        textColor: Colors.white,
      );

      isNookCreating.value = false;
      return true;
    } on FirebaseException catch (e) {
      isNookCreating.value = false;
      // Fluttertoast.showToast(
      //   msg: "Nook Creation Failed",
      //   backgroundColor: Colors.red,
      //   textColor: Colors.white,
      // );
      log("Batch write failed: $e");
      return false;
    }
  }

  Future<void> uploadImageFromLocalStorage() async {
    try {
      final image = await ImagePicker().pickImage(source: ImageSource.gallery);

      if (image == null) {
        isImageUploadedLocally.value = false;
        return;
      }

      selectedImage.value = image.path;
      uploadImage = File(selectedImage.value!);
      log(uploadImage!.path.toString());
      isImageUploadedLocally.value = true;
    } catch (e) {
      isImageUploadedLocally.value = false;
      _showErrorToast('Error selecting image: $e');
    }
  }

  Future<String> uploadImageToFirebase() async {
    if (uploadImage == null) {
      _showErrorToast("Please upload your image to proceed");
      return "";
    }

    try {
      isImageUploadingToFirebase.value = true;

      final storage = FirebaseStorage.instance;
      final storageRef = storage.ref().child('NookProfilePictures');

      // Fix the incorrect file path issue
      final fileName = '${DateTime.now().millisecondsSinceEpoch}.jpg';
      final fileRef = storageRef.child(fileName);

      final snapshot = await fileRef.putFile(uploadImage!);

      final downloadUrl = await snapshot.ref.getDownloadURL();
      log("the download url is >> $downloadUrl");

      log('Image uploaded: $downloadUrl');

      // await FirebaseFirestore.instance.collection("users").doc(user).update({
      //   'userImageURL': downloadUrl,
      // });

      Get.offAllNamed(AppRoutes.userDashBoard);
      return downloadUrl;
    } on FirebaseException catch (e) {
      log(e.message.toString());
      _showErrorToast(e.message ?? 'Firebase error occurred');
    } catch (e) {
      log(e.toString());
      _showErrorToast('Error uploading image: $e');
    } finally {
      isImageUploadingToFirebase.value = false;
    }
    return "";
  }

  // Show error toast
  void _showErrorToast(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.CENTER,
      timeInSecForIosWeb: 1,
      backgroundColor: Colors.black,
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }

  // Handle proceed button press
  Future<void> onProceedPressed() async {
    if (isImageUploadedLocally.value && !isImageUploadingToFirebase.value) {
      await uploadImageToFirebase();
    } else {
      _showErrorToast("Please upload your image to proceed");
    }
  }
}
