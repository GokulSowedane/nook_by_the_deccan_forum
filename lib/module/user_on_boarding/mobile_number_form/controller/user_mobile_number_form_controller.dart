// controllers/user_mobile_number_controller.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/utils/safe_controller_mixin.dart';
import 'package:nook_by_the_deccan_forum/routes/app_routes.dart';

class UserMobileNumberFormController extends GetxController
    with SafeControllerMixin {
  final phoneNumber = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final String userUID = Get.arguments as String;

  Future<void> submitPhoneNumber() async {
    if (!isControllerValid) return;

    if (formKey.currentState?.validate() == true) {
      String number = phoneNumber.text.trim();
      try {
        FirebaseFirestore db = FirebaseFirestore.instance;
        final usersCollectionRef = db.collection("users");
        final docRef = usersCollectionRef.doc(userUID);
        await docRef.update({"phoneNumber": "+44 $number"});
        Get.toNamed(
          AppRoutes.userProfilePictureFormPage,
          arguments: userUID, // pass your userUID here
        );
      } on FirebaseException catch (e) {
        safeCall(() => Fluttertoast.showToast(msg: e.message.toString()));
      }
    } else {
      safeCall(
        () => Fluttertoast.showToast(msg: "Please enter a valid phone number"),
      );
    }
  }

  @override
  void onClose() {
    safeDisposeController(phoneNumber);
    super.onClose();
  }

  // Safe getter method
  String? get phoneNumberText => isControllerValid ? phoneNumber.text : null;
}
