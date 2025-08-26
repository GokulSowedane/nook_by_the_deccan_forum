import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/user/user_model.dart';

class UserProfileController extends GetxController {
  Rx<UserProfileModel?> userProfile = Rx<UserProfileModel?>(null);
  Rx<UserProfileModel?> selectedUserProfile = Rx<UserProfileModel?>(null);

  @override
  void onInit() {
    super.onInit();
    // Automatically load user profile when controller is initialized
    _loadUserProfile();
  }

  void _loadUserProfile() {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) {
      log("UserProfileController: Loading profile for UID: $uid");
      FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .snapshots()
          .listen(
            (snapshot) {
              if (snapshot.exists) {
                userProfile.value = UserProfileModel.fromMap(snapshot.data()!);
                log(
                  "UserProfileController: User profile updated: ${userProfile.value?.firstName} ${userProfile.value?.lastName}",
                );
              } else {
                log("UserProfileController: User document does not exist");
              }
            },
            onError: (error) {
              log("UserProfileController: Error loading profile: $error");
            },
          );
    } else {
      log("UserProfileController: No current user UID available");
    }
    log("the user profile data is ${userProfile.value.toString()}");
  }

  /// Manually load user profile (called after authentication is complete)
  void loadUserProfileAfterAuth() {
    _loadUserProfile();
  }

  /// Force refresh user profile data (useful for debugging)
  Future<void> refreshUserProfile() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) {
      try {
        final snapshot =
            await FirebaseFirestore.instance.collection('users').doc(uid).get();
        if (snapshot.exists && snapshot.data() != null) {
          userProfile.value = UserProfileModel.fromMap(snapshot.data()!);
          log(
            "UserProfileController: User profile refreshed: ${userProfile.value?.firstName} ${userProfile.value?.lastName}",
          );
        } else {
          log(
            "UserProfileController: User document does not exist during refresh",
          );
        }
      } catch (e) {
        log("UserProfileController: Error refreshing profile: $e");
      }
    }
  }

  Future<UserProfileModel?> loadSelectedUserProfile({
    required String uid,
  }) async {
    try {
      final snapshot =
          await FirebaseFirestore.instance.collection('users').doc(uid).get();
      if (snapshot.exists && snapshot.data() != null) {
        final model = UserProfileModel.fromMap(snapshot.data()!);
        selectedUserProfile.value = model;
        return model;
      }
    } catch (e) {
      log("the error is $e");
    }
    return null;
  }

  /// Updates the user profile in Firestore with the given data
  Future<void> updateUserProfile(Map<String, dynamic> data) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .update(data);
      // Optionally reload the profile
      _loadUserProfile();
    }
  }

  /// Clears the user profile (for logout)
  void clearUserProfile() {
    userProfile.value = null;
    selectedUserProfile.value = null;
  }
}
