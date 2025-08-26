import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:nook_by_the_deccan_forum/routes/app_routes.dart';

class LoginController extends GetxController {
  var isLoading = false.obs;

  Future<void> signInWithGoogle(BuildContext context) async {
    isLoading.value = true;
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) {
        isLoading.value = false;
        return;
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await FirebaseAuth.instance.signInWithCredential(
        credential,
      );

      final user = userCredential.user;
      if (user == null) {
        isLoading.value = false;
        if (Get.isSnackbarOpen == false) {
          Get.snackbar('Sign-in', 'Failed to sign in.');
        }
        return;
      }

      // Check Firestore for user document
      final userDoc =
          await FirebaseFirestore.instance
              .collection('users')
              .doc(user.uid)
              .get();

      if (!userDoc.exists) {
        // User data not in Firestore, go to name form
        Get.toNamed(
          AppRoutes.userNameFormPage,
          arguments: user, // pass your Firebase User object here
        );
        if (Get.isSnackbarOpen == false) {
          Get.snackbar('Welcome', 'Please complete your profile!');
        }
      } else {
        // User data exists, go to dashboard
        Get.toNamed(AppRoutes.userDashBoard);
        if (Get.isSnackbarOpen == false) {
          Get.snackbar('Welcome', 'Welcome back!');
        }
      }
    } catch (e) {
      log(e.toString());
      if (Get.isSnackbarOpen == false) {
        Get.snackbar('Error signing in', '$e');
      }
    } finally {
      isLoading.value = false;
    }
  }
}
