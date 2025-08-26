import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/nook/nook_model.dart';
import 'package:nook_by_the_deccan_forum/data/models/user/user_model.dart';
import 'package:nook_by_the_deccan_forum/module/user/controller/user_profile_controller.dart';

class BannedUsersController extends GetxController {
  final UserProfileController userProfileController =
      Get.find<UserProfileController>();

  RxList<UserProfileModel> bannedUsers = <UserProfileModel>[].obs;
  RxBool isLoading = false.obs;
  RxBool isRemovingBan = false.obs;
  RxString selectedNookId = ''.obs;

  // Store nook data for reference
  NookModel? currentNook;

  /// Load banned users for a specific nook
  Future<void> loadBannedUsers(String nookId) async {
    try {
      isLoading.value = true;
      selectedNookId.value = nookId;

      // Get nook data
      final nookSnapshot =
          await FirebaseFirestore.instance.collection('nook').doc(nookId).get();

      if (nookSnapshot.exists) {
        currentNook = NookModel.fromMap(nookSnapshot.data()!);

        // Load user profiles for banned users
        final bannedUserProfiles = <UserProfileModel>[];

        for (final uid in currentNook!.bannedUserList) {
          final userProfile = await userProfileController
              .loadSelectedUserProfile(uid: uid);
          if (userProfile != null) {
            bannedUserProfiles.add(userProfile);
          }
        }

        bannedUsers.value = bannedUserProfiles;
      }
    } catch (e) {
      log("Error loading banned users: $e");
      Get.snackbar(
        'Error',
        'Failed to load banned users',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Remove ban for a specific user
  Future<void> removeBan(String userId) async {
    try {
      isRemovingBan.value = true;

      if (currentNook == null) {
        throw Exception('Nook data not available');
      }

      // Remove user from banned list
      final updatedBannedList = List<String>.from(currentNook!.bannedUserList)
        ..remove(userId);

      // Update nook document
      await FirebaseFirestore.instance
          .collection('nook')
          .doc(selectedNookId.value)
          .update({'bannedUserList': updatedBannedList});

      // Update local nook data
      currentNook = currentNook!.copyWith(bannedUserList: updatedBannedList);

      // Remove user from local list
      bannedUsers.removeWhere((user) => user.userUID == userId);

      Get.snackbar(
        'Success',
        'User ban removed successfully',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      log("Error removing ban: $e");
      Get.snackbar(
        'Error',
        'Failed to remove ban',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isRemovingBan.value = false;
    }
  }

  /// Refresh banned users list
  Future<void> refreshBannedUsers() async {
    if (selectedNookId.value.isNotEmpty) {
      await loadBannedUsers(selectedNookId.value);
    }
  }
}
