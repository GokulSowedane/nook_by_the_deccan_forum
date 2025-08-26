import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/ask_for_help/ask_for_support_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/nook_data_home_controller.dart';
import 'package:nook_by_the_deccan_forum/module/user/controller/user_profile_controller.dart';

class AskForProfessionalSupportController extends GetxController {
  final RxList<AskForSupportModel> supportRequests = <AskForSupportModel>[].obs;
  final RxList<AskForSupportModel> allSupportRequests =
      <AskForSupportModel>[].obs;
  final RxBool isLoading = false.obs;
  Worker? _supportRequestsWorker;
  final userProfileController = Get.find<UserProfileController>();
  final nookDataController = Get.find<NookDataHomeController>();

  @override
  void onInit() {
    super.onInit();
    log("ask for support controller on init");
    fetchSupportRequests();
    // Inject sample data if empty and in debug mode
    _supportRequestsWorker = ever(allSupportRequests, (_) {
      if (kDebugMode && allSupportRequests.isEmpty) {
        _injectSampleData();
      }
    });
  }

  @override
  void onClose() {
    _supportRequestsWorker?.dispose();
    super.onClose();
  }

  void _injectSampleData() {
    final now = DateTime.now();
    allSupportRequests.value = [
      AskForSupportModel(
        adminRejectionMessage: 'Rejected by admin',
        id: 'sample1',
        userId: 'user1',
        userimageURL: '',
        userName: 'Alice Demo',
        userEmail: 'alice@example.com',
        userMobile: '+1234567890',
        userFcmToken: '',
        postContent: 'I need help with my housing situation.',
        typeOfSuppport: 'Housing',
        typeOfProfessionalNeeded: 'Social Worker',
        adminApprovalStatus: 'pending',
        chatStatus: 'open',
        createdAt: now.subtract(const Duration(days: 1)),
      ),
      AskForSupportModel(
        adminRejectionMessage: 'Rejected by admin',
        id: 'sample2',
        userId: 'user2',
        userimageURL: '',
        userName: 'Bob Demo',
        userEmail: 'bob@example.com',
        userMobile: '+1987654321',
        userFcmToken: '',
        postContent: 'Looking for emotional support after a loss.',
        typeOfSuppport: 'Emotional',
        typeOfProfessionalNeeded: 'Therapist',
        adminApprovalStatus: 'pending',
        chatStatus: 'open',
        createdAt: now.subtract(const Duration(hours: 5)),
      ),
      AskForSupportModel(
        adminRejectionMessage: 'Rejected by admin',
        id: 'sample3',
        userId: 'user3',
        userimageURL: '',
        userName: 'Charlie Demo',
        userEmail: 'charlie@example.com',
        userMobile: '+1122334455',
        userFcmToken: '',
        postContent: 'Thank you for the support, it helped a lot!',
        typeOfSuppport: 'Medical',
        typeOfProfessionalNeeded: 'Doctor',
        adminApprovalStatus: 'pending',
        chatStatus: 'completed',
        createdAt: now.subtract(const Duration(days: 3)),
      ),
    ];
  }

  Future<void> fetchSupportRequests() async {
    log("fetch support requests");
    isLoading.value = true;
    try {
      final String userUID = userProfileController.userProfile.value!.userUID!;
      final nookId = nookDataController.nookModel.value?.docID;

      if (nookId == null || nookId.isEmpty) {
        supportRequests.clear();
        isLoading.value = false;
        return;
      }
      final snapshot =
          await FirebaseFirestore.instance
              .collection('nook')
              .doc(nookId)
              .collection('askForProfessionalSupport')
              .where("userId", isEqualTo: userUID)
              .get();
      supportRequests.value =
          snapshot.docs
              .map((doc) => AskForSupportModel.fromMap(doc.data()))
              .toList();
    } catch (e) {
      supportRequests.clear();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchAllSupportRequests() async {
    log("fetch all support requests");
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
              .collection('askForProfessionalSupport')
              .orderBy('createdAt', descending: true)
              .get();

      allSupportRequests.value =
          snapshot.docs.map((doc) {
            final data = doc.data();
            data['id'] = doc.id; // Add document ID to the data
            return AskForSupportModel.fromMap(data);
          }).toList();
    } catch (e) {
      log("Error fetching all support requests: $e");
      allSupportRequests.clear();
    } finally {
      isLoading.value = false;
    }
  }

  // Expose user and nook data for convenience
  get userProfile => userProfileController.userProfile.value;
  get nookModel => nookDataController.nookModel.value;

  Future<void> uploadSupportRequest(AskForSupportModel model) async {
    final nookId = nookModel?.docID;
    if (nookId == null || nookId.isEmpty) throw Exception('No nook selected');
    final docRef =
        FirebaseFirestore.instance
            .collection('nook')
            .doc(nookId)
            .collection('askForProfessionalSupport')
            .doc();
    final newModel = model.copyWith(id: docRef.id);
    await docRef.set(newModel.toMap());
    await fetchSupportRequests();
  }

  Future<void> updateChatStatusToCompleted(String supportId) async {
    final nookId = nookModel?.docID;
    if (nookId == null || nookId.isEmpty) throw Exception('No nook selected');
    final docRef = FirebaseFirestore.instance
        .collection('nook')
        .doc(nookId)
        .collection('askForProfessionalSupport')
        .doc(supportId);
    await docRef.update({'chatStatus': 'completed'});
    await fetchSupportRequests();
  }
}
