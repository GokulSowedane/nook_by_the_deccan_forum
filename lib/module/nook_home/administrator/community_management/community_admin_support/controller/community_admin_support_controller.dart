import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/ask_for_help/ask_for_support_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/nook_data_home_controller.dart';
import 'package:nook_by_the_deccan_forum/module/user/controller/user_profile_controller.dart';

class CommunityAdminSupportController extends GetxController {
  final RxList<AskForSupportModel> allSupportRequests =
      <AskForSupportModel>[].obs;
  final RxList<AskForSupportModel> pendingRequests = <AskForSupportModel>[].obs;
  final RxList<AskForSupportModel> approvedRequests =
      <AskForSupportModel>[].obs;
  final RxList<AskForSupportModel> completedRequests =
      <AskForSupportModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString selectedFilter = 'all'.obs;

  final userProfileController = Get.find<UserProfileController>();
  final nookDataController = Get.find<NookDataHomeController>();

  @override
  void onInit() {
    super.onInit();
    log("Community admin support controller on init");
    fetchAllSupportRequests();
  }

  Future<void> fetchAllSupportRequests() async {
    log("fetch all support requests for admin");
    isLoading.value = true;
    try {
      final nookId = nookDataController.nookModel.value?.docID;

      if (nookId == null || nookId.isEmpty) {
        allSupportRequests.clear();
        isLoading.value = false;
        return;
      }

      final snapshot =
          await FirebaseFirestore.instance
              .collection('nook')
              .doc(nookId)
              .collection('askForSupport')
              .orderBy('createdAt', descending: true)
              .get();

      allSupportRequests.value =
          snapshot.docs.map((doc) {
            final data = doc.data();
            data['id'] = doc.id; // Add document ID to the data
            return AskForSupportModel.fromMap(data);
          }).toList();

      _filterRequests();
    } catch (e) {
      log("Error fetching support requests: $e");
      allSupportRequests.clear();
    } finally {
      isLoading.value = false;
    }
  }

  void _filterRequests() {
    pendingRequests.value =
        allSupportRequests
            .where((request) => request.adminApprovalStatus == 'pending')
            .toList();

    approvedRequests.value =
        allSupportRequests
            .where((request) => request.adminApprovalStatus == 'approved')
            .toList();

    completedRequests.value =
        allSupportRequests
            .where((request) => request.chatStatus == 'completed')
            .toList();
  }

  void setFilter(String filter) {
    selectedFilter.value = filter;
  }

  List<AskForSupportModel> get filteredRequests {
    switch (selectedFilter.value) {
      case 'pending':
        return pendingRequests;
      case 'approved':
        return approvedRequests;
      case 'completed':
        return completedRequests;
      default:
        return allSupportRequests;
    }
  }

  Future<void> updateRequestStatus(String requestId, String status) async {
    try {
      final nookId = nookDataController.nookModel.value?.docID;
      if (nookId == null || nookId.isEmpty) {
        throw Exception('No nook selected');
      }

      await FirebaseFirestore.instance
          .collection('nook')
          .doc(nookId)
          .collection('askForSupport')
          .doc(requestId)
          .update({'adminApprovalStatus': status});

      await fetchAllSupportRequests();

      Get.snackbar(
        'Success',
        'Request status updated successfully',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      log("Error updating request status: $e");
      Get.snackbar(
        'Error',
        'Failed to update request status',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> assignProfessional(
    String requestId,
    String professionalId,
    String professionalName,
    String professionalEmail,
    String professionalPhone,
    String professionalImageURL,
    String professionalFcmToken,
  ) async {
    try {
      final nookId = nookDataController.nookModel.value?.docID;
      if (nookId == null || nookId.isEmpty) {
        throw Exception('No nook selected');
      }

      await FirebaseFirestore.instance
          .collection('nook')
          .doc(nookId)
          .collection('askForSupport')
          .doc(requestId)
          .update({
            'assinedProfessionalId': professionalId,
            'assinedProfessionalStatus': 'assigned',
            'assinedProfessionalImageURL': professionalImageURL,
            'assinedProfessionalemail': professionalEmail,
            'assinedProfessionalphone': professionalPhone,
            'assinedProfessionalFcmToken': professionalFcmToken,
            'adminApprovalStatus': 'approved',
          });

      await fetchAllSupportRequests();

      Get.snackbar(
        'Success',
        'Professional assigned successfully',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      log("Error assigning professional: $e");
      Get.snackbar(
        'Error',
        'Failed to assign professional',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> refreshData() async {
    await fetchAllSupportRequests();
  }

  // Get statistics
  int get totalRequests => allSupportRequests.length;
  int get pendingCount => pendingRequests.length;
  int get approvedCount => approvedRequests.length;
  int get completedCount => completedRequests.length;
}
