import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/nook/nook_model.dart';
import 'package:nook_by_the_deccan_forum/data/models/user/user_model.dart';
import 'package:nook_by_the_deccan_forum/module/user/controller/user_profile_controller.dart';

class WarnedUsersController extends GetxController {
  final UserProfileController userProfileController =
      Get.find<UserProfileController>();

  RxList<UserProfileModel> warnedUsers = <UserProfileModel>[].obs;
  RxBool isLoading = false.obs;
  RxBool isRemovingWarning = false.obs;
  RxString selectedNookId = ''.obs;

  // Store nook data for reference
  NookModel? currentNook;

  /// Load warned users for a specific nook
  Future<void> loadWarnedUsers(String nookId) async {
    try {
      isLoading.value = true;
      selectedNookId.value = nookId;

      // Get nook data
      final nookSnapshot =
          await FirebaseFirestore.instance.collection('nook').doc(nookId).get();

      if (nookSnapshot.exists) {
        currentNook = NookModel.fromMap(nookSnapshot.data()!);

        final warnedUserProfiles = <UserProfileModel>[];

        for (final uid in currentNook!.warnedUserList) {
          // Try to load user profile using UserProfileController first
          UserProfileModel? userProfile = await userProfileController
              .loadSelectedUserProfile(uid: uid);

          // If UserProfileController fails, try direct Firestore approach
          userProfile ??= await _loadUserProfileDirectly(uid);

          if (userProfile != null) {
            warnedUserProfiles.add(userProfile);
          }
        }

        warnedUsers.value = warnedUserProfiles;
      }
    } catch (e) {
      log("Error loading warned users: $e");
      Get.snackbar(
        'Error',
        'Failed to load warned users',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Fallback method to load user profile directly from Firestore
  Future<UserProfileModel?> _loadUserProfileDirectly(String uid) async {
    try {
      final userSnapshot =
          await FirebaseFirestore.instance.collection('users').doc(uid).get();

      if (userSnapshot.exists) {
        return UserProfileModel.fromMap(userSnapshot.data()!);
      }
    } catch (e) {
      log("Error loading user profile directly: $e");
    }
    return null;
  }

  Future<void> removeWarning(String userId) async {
    try {
      isRemovingWarning.value = true;

      if (currentNook == null) {
        throw Exception('Nook data not available');
      }

      final updatedWarnedList = List<String>.from(currentNook!.warnedUserList)
        ..remove(userId);

      // Update nook document
      await FirebaseFirestore.instance
          .collection('nook')
          .doc(selectedNookId.value)
          .update({'warnedUserList': updatedWarnedList});

      // Update local nook data
      currentNook = currentNook!.copyWith(warnedUserList: updatedWarnedList);

      // Remove user from local list
      warnedUsers.removeWhere((user) => user.userUID == userId);

      Get.snackbar(
        'Success',
        'User warning removed successfully',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      log("Error removing warning: $e");
      Get.snackbar(
        'Error',
        'Failed to remove warning',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isRemovingWarning.value = false;
    }
  }

  Future<void> refreshWarnedUsers() async {
    if (selectedNookId.value.isNotEmpty) {
      await loadWarnedUsers(selectedNookId.value);
    }
  }
}
