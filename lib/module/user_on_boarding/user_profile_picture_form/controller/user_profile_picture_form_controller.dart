import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nook_by_the_deccan_forum/routes/app_routes.dart';

class UserProfilePictureFormController extends GetxController {
  // Observable variables
  final isImageUploadedLocally = false.obs;
  final isImageUploadingToFirebase = false.obs;
  final selectedImage = Rxn<String>();

  // Changed from Rxn<File>() to File?
  File? uploadImage;

  // Get userUID from route arguments

  // Upload image from local storage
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

  Future<void> uploadImageToFirebase() async {
    final user = FirebaseAuth.instance.currentUser!.uid;
    if (uploadImage == null) {
      _showErrorToast("Please upload your image to proceed");
      return;
    }

    try {
      isImageUploadingToFirebase.value = true;

      final storage = FirebaseStorage.instance;
      final storageRef = storage.ref().child('ProfilePictures');

      // Fix the incorrect file path issue
      final fileName = '${DateTime.now().millisecondsSinceEpoch}.jpg';
      final fileRef = storageRef.child(fileName);

      final snapshot = await fileRef.putFile(uploadImage!);

      final downloadUrl = await snapshot.ref.getDownloadURL();
      log("the download url is >> $downloadUrl");

      log('Image uploaded: $downloadUrl');

      await FirebaseFirestore.instance.collection("users").doc(user).update({
        'userImageURL': downloadUrl,
        'isFormFillComplete': true,
      });

      Get.offAllNamed(AppRoutes.userDashBoard);
    } on FirebaseException catch (e) {
      log(e.message.toString());
      _showErrorToast(e.message ?? 'Firebase error occurred');
    } catch (e) {
      log(e.toString());
      _showErrorToast('Error uploading image: $e');
    } finally {
      isImageUploadingToFirebase.value = false;
    }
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
