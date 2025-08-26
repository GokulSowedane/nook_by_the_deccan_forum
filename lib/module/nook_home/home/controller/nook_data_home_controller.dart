import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/module/user_home/controller/nook_change_controller.dart'
    show NookChangeController;
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../data/models/nook/nook_model.dart';

class NookDataHomeController extends GetxController {
  Rx<NookModel?> nookModel = Rx<NookModel?>(null);
  RxBool isLoading = true.obs;
  RxBool isUserWarned = false.obs;
  RxBool isUserBanned = false.obs;
  RxBool showWarningCard = false.obs;

  @override
  void onInit() {
    super.onInit();

    // Listen to community changes
    ever<String>(
      Get.find<NookChangeController>().selectedNookID,
      (newId) => _loadNookData(newId),
    );

    // Load initial data
    final currentId = Get.find<NookChangeController>().currentCommunityId;
    if (currentId.isNotEmpty) {
      _loadNookData(currentId);
    }
  }

  void _loadNookData(String nookID) {
    if (nookID.isNotEmpty) {
      isLoading.value = true;

      FirebaseFirestore.instance
          .collection('nook')
          .doc(nookID)
          .snapshots()
          .listen((snapshot) {
            if (snapshot.exists) {
              nookModel.value = NookModel.fromMap(snapshot.data()!);
              log("Nook loaded: ${nookModel.value!.nookName}");

              // Check if current user is warned
              _checkUserWarningStatus();
            } else {
              nookModel.value = null;
              log("Nook not found for ID: $nookID");
            }

            isLoading.value = false;
          });
    }
  }

  void _checkUserWarningStatus() async {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser != null && nookModel.value != null) {
      final isWarned = nookModel.value!.warnedUserList.contains(
        currentUser.uid,
      );
      final isBanned = nookModel.value!.bannedUserList.contains(
        currentUser.uid,
      );

      // If user was previously warned but is no longer warned, reset the state
      if (isUserWarned.value && !isWarned) {
        resetWarningState();
      }

      isUserWarned.value = isWarned;
      isUserBanned.value = isBanned;

      // Check if warning has been shown before using SharedPreferences
      if (isWarned) {
        final prefs = await SharedPreferences.getInstance();
        final warningKey =
            'warning_shown_${nookModel.value!.docID}_${currentUser.uid}';
        final hasWarningBeenShown = prefs.getBool(warningKey) ?? false;

        if (!hasWarningBeenShown) {
          showWarningCard.value = true;
        }
      }
    }
  }

  void dismissWarningCard() async {
    showWarningCard.value = false;

    // Save to SharedPreferences that warning has been shown
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser != null && nookModel.value != null) {
      final prefs = await SharedPreferences.getInstance();
      final warningKey =
          'warning_shown_${nookModel.value!.docID}_${currentUser.uid}';
      await prefs.setBool(warningKey, true);
    }
  }

  void showWarningCardAgain() async {
    if (isUserWarned.value) {
      showWarningCard.value = true;

      // Save to SharedPreferences that warning has been shown again
      final currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser != null && nookModel.value != null) {
        final prefs = await SharedPreferences.getInstance();
        final warningKey =
            'warning_shown_${nookModel.value!.docID}_${currentUser.uid}';
        await prefs.setBool(warningKey, true);
      }
    }
  }

  /// Reset warning state for testing or when user is unwarned
  void resetWarningState() async {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser != null && nookModel.value != null) {
      final prefs = await SharedPreferences.getInstance();
      final warningKey =
          'warning_shown_${nookModel.value!.docID}_${currentUser.uid}';
      await prefs.remove(warningKey);
      showWarningCard.value = false;
    }
  }

  bool get isCurrentUserWarned {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser != null && nookModel.value != null) {
      return nookModel.value!.warnedUserList.contains(currentUser.uid);
    }
    return false;
  }

  bool get isCurrentUserBanned {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser != null && nookModel.value != null) {
      return nookModel.value!.bannedUserList.contains(currentUser.uid);
    }
    return false;
  }

  /// Check if user can perform actions (not banned and not warned)
  bool get canUserPerformActions {
    return !isCurrentUserBanned && !isCurrentUserWarned;
  }

  /// Check if user can post (not banned, but can be warned)
  bool get canUserPost {
    return !isCurrentUserBanned;
  }
}
