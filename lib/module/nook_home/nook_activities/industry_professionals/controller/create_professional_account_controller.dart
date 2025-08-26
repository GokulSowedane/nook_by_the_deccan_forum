import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nook_by_the_deccan_forum/data/models/industry_professional/industry_professional_model.dart';
import 'package:nook_by_the_deccan_forum/data/models/user/user_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/nook_data_home_controller.dart';
import 'package:nook_by_the_deccan_forum/module/user/controller/user_profile_controller.dart';

class CreateProfessionalAccountController extends GetxController {
  final UserProfileController _userProfileController =
      Get.find<UserProfileController>();
  final NookDataHomeController _nookDataController =
      Get.find<NookDataHomeController>();

  Rx<UserProfileModel?> get userProfile => _userProfileController.userProfile;

  // Form controllers
  final fullNameController = TextEditingController();
  final professionController = TextEditingController();
  final experienceController = TextEditingController();
  final companyController = TextEditingController();
  final designationController = TextEditingController();
  final hourlyRateController = TextEditingController();
  final bioController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final linkedInController = TextEditingController();
  final websiteController = TextEditingController();

  // Certificate handling
  final RxList<String> certificateUrls = <String>[].obs;
  final RxBool isUploading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeFormData();
  }

  void _initializeFormData() {
    final user = userProfile.value;
    if (user != null) {
      fullNameController.text =
          '${user.firstName ?? ''} ${user.lastName ?? ''}'.trim();
      professionController.text = user.profession ?? '';
      experienceController.text = user.industryExperience ?? '';
      emailController.text = user.emailId ?? '';
      phoneController.text = user.phoneNumber ?? '';
    }
  }

  @override
  void onClose() {
    fullNameController.dispose();
    professionController.dispose();
    experienceController.dispose();
    companyController.dispose();
    designationController.dispose();
    hourlyRateController.dispose();
    bioController.dispose();
    emailController.dispose();
    phoneController.dispose();
    linkedInController.dispose();
    websiteController.dispose();
    super.onClose();
  }

  Future<void> pickAndUploadCertificate() async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? pickedFile = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (pickedFile == null) return;

      isUploading.value = true;

      final String fileName =
          'certificates/${userProfile.value?.userUID ?? 'unknown'}_${DateTime.now().millisecondsSinceEpoch}.jpg';
      final Reference storageRef = FirebaseStorage.instance.ref().child(
        fileName,
      );

      final UploadTask uploadTask = storageRef.putFile(File(pickedFile.path));

      final TaskSnapshot snapshot = await uploadTask;
      final String downloadUrl = await snapshot.ref.getDownloadURL();

      certificateUrls.add(downloadUrl);
      Fluttertoast.showToast(msg: "Certificate uploaded successfully");
    } catch (e) {
      Fluttertoast.showToast(msg: "Failed to upload certificate: $e");
    } finally {
      isUploading.value = false;
    }
  }

  void removeCertificate(int index) {
    if (index >= 0 && index < certificateUrls.length) {
      certificateUrls.removeAt(index);
    }
  }

  Future<void> updateProfessionalProfile() async {
    // Show loading dialog
    Get.dialog(
      WillPopScope(
        onWillPop: () async => false,
        child: Center(child: CircularProgressIndicator()),
      ),
      barrierDismissible: false,
    );

    try {
      if (_nookDataController.nookModel.value == null) {
        throw Exception('No nook selected');
      }

      final user = userProfile.value;
      if (user == null) {
        throw Exception('User profile not found');
      }

      // Create professional account data
      final professionalData = IndustryProfessionalModel(
        isActive: false,
        isVerified: false,
        expertise: [],
        id: user.userUID!,
        userDocumentID: user.userUID!,
        nookID: _nookDataController.nookModel.value!.docID,
        fullName: fullNameController.text,
        email: emailController.text,
        phoneNumber: phoneController.text,
        fcmToken: user.fcmToken ?? '',
        profession: professionController.text,
        company: companyController.text,
        designation: designationController.text,
        hourlyRate: double.tryParse(hourlyRateController.text) ?? 0,
        profilePictureUrl: user.userImageURL,
        bio: bioController.text,
        certifications: certificateUrls,
        linkedInProfile: linkedInController.text,
        websiteUrl: websiteController.text,
        yearsOfExperience: int.tryParse(experienceController.text) ?? 0,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      // Upload to nook's industry professionals collection
      await FirebaseFirestore.instance
          .collection('nook')
          .doc(_nookDataController.nookModel.value!.docID)
          .collection('industry Professionals')
          .doc(user.userUID)
          .set(professionalData.toJson());

      // Close loading dialog
      Get.back();

      Fluttertoast.showToast(msg: "Professional profile updated successfully");
      // Navigate back after successful update
      Get.close(2);
    } catch (e) {
      // Close loading dialog
      Get.back();
      Fluttertoast.showToast(msg: "Failed to update professional profile: $e");
    }
  }
}
