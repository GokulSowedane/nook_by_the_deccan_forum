// controllers/user_name_controller.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/utils/safe_controller_mixin.dart';
import 'package:nook_by_the_deccan_forum/data/models/user/user_model.dart';
import 'package:nook_by_the_deccan_forum/routes/app_routes.dart';

class UserNameController extends GetxController with SafeControllerMixin {
  final firstName = TextEditingController();
  final lastName = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final isLoading = false.obs;
  late final User user;

  @override
  void onInit() {
    super.onInit();
    final arg = Get.arguments;
    if (arg is User) {
      user = arg;
    } else {
      final current = FirebaseAuth.instance.currentUser;
      if (current == null) {
        // If no user, navigate back to login safely
        Get.offAllNamed(AppRoutes.login);
        return;
      }
      user = current;
    }
  }

  Future<void> submitName() async {
    if (!isControllerValid) return;

    if (formKey.currentState?.validate() == true) {
      safeUpdate(isLoading, true);

      try {
        final messaging = FirebaseMessaging.instance;
        final token = await messaging.getToken();

        final userModel = UserProfileModel(
          userUID: user.uid,
          fcmToken: token ?? "",
          emailId: user.email,
          firstName: firstName.text.trim(),
          lastName: lastName.text.trim(),
        );

        await FirebaseFirestore.instance
            .collection("users")
            .doc(user.uid)
            .set(userModel.toMap());

        Get.toNamed(AppRoutes.userMobileNumberFormPage, arguments: user.uid);
      } catch (e) {
        safeCall(() => Fluttertoast.showToast(msg: e.toString()));
      } finally {
        safeUpdate(isLoading, false);
      }
    } else {
      safeCall(() => Fluttertoast.showToast(msg: "Please fill first name"));
    }
  }

  @override
  void onClose() {
    safeDisposeController(firstName);
    safeDisposeController(lastName);
    super.onClose();
  }

  // Safe getter methods to check if controller is still valid
  bool get isFormValid => isControllerValid && firstName.text.isNotEmpty;

  String? get firstNameText => isControllerValid ? firstName.text : null;
  String? get lastNameText => isControllerValid ? lastName.text : null;
}
