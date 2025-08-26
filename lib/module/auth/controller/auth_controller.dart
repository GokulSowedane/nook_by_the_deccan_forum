import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/user/user_model.dart';
import 'package:nook_by_the_deccan_forum/module/auth/class/signout_service.dart';
import 'package:nook_by_the_deccan_forum/module/user/controller/user_profile_controller.dart';
import 'package:nook_by_the_deccan_forum/routes/app_routes.dart';

class AuthController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Rxn<User> firebaseUser = Rxn<User>();
  Rx<UserProfileModel?> userProfile = Rx<UserProfileModel?>(null);
  Rx<bool> isLoadingProfile = false.obs;
  Worker? _authWorker;

  @override
  void onInit() {
    super.onInit();
    firebaseUser.bindStream(_auth.authStateChanges());
    _authWorker = ever(firebaseUser, _handleAuthChanged);
  }

  @override
  void onClose() {
    _authWorker?.dispose();
    super.onClose();
  }

  void _handleAuthChanged(User? user) async {
    if (user == null) {
      // Clear user profile when user is null
      userProfile.value = null;
      Get.offAllNamed(AppRoutes.login);
    } else {
      await _loadUserProfileAndRoute(user.uid);
    }
  }

  Future<void> _loadUserProfileAndRoute(String uid) async {
    try {
      isLoadingProfile.value = true;
      log('Loading user profile for UID: $uid');

      final snapshot = await _firestore.collection('users').doc(uid).get();

      if (snapshot.exists && snapshot.data() != null) {
        userProfile.value = UserProfileModel.fromMap(snapshot.data()!);
        log(
          'User profile loaded: ${userProfile.value?.firstName} ${userProfile.value?.lastName}',
        );
        log('isFormFillComplete: ${userProfile.value?.isFormFillComplete}');

        // Check if profile is completed
        if (userProfile.value?.isFormFillComplete == true) {
          log('Profile is complete, navigating to dashboard');
          // Trigger UserProfileController to start listening for changes
          final userProfileController = Get.find<UserProfileController>();
          userProfileController.loadUserProfileAfterAuth();
          // Add a small delay to ensure proper initialization
          await Future.delayed(const Duration(milliseconds: 100));
          Get.offAllNamed(AppRoutes.userDashBoard);
        } else {
          log('Profile is incomplete, navigating to onboarding');
          // Profile not completed, route to first onboarding step
          Get.offAllNamed(AppRoutes.userNameFormPage);
        }
      } else {
        log('User document does not exist, navigating to onboarding');
        // User document doesn't exist, route to onboarding with user object
        Get.offAllNamed(AppRoutes.userNameFormPage);
      }
    } catch (e) {
      log('Error loading user profile: $e');
      // On error, route to login
      Get.offAllNamed(AppRoutes.login);
    } finally {
      isLoadingProfile.value = false;
    }
  }

  bool get isLoggedIn => firebaseUser.value != null;

  final AuthService _authService = AuthService();
  final isLoading = false.obs;

  Future<void> logout(context) async {
    try {
      isLoading.value = true;
      await _authService.signOut(context);
      Get.offAllNamed(AppRoutes.login); // Navigate to login page after logout
    } catch (e) {
      log(e.toString());
      ScaffoldMessenger.of(
        // ignore: use_build_context_synchronously
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      isLoading.value = false;
    }
  }
}
