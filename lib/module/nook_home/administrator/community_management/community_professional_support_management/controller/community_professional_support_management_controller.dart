import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/ask_for_help/ask_for_support_model.dart';
import 'package:nook_by_the_deccan_forum/data/models/industry_professional/industry_professional_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/nook_data_home_controller.dart';

class CommunityProfessionalSupportManagementController extends GetxController {
  final RxList<AskForSupportModel> allSupportRequests =
      <AskForSupportModel>[].obs;
  final RxList<AskForSupportModel> approvedRequests =
      <AskForSupportModel>[].obs;
  final RxList<AskForSupportModel> rejectedRequests =
      <AskForSupportModel>[].obs;
  final RxList<AskForSupportModel> ongoingRequests = <AskForSupportModel>[].obs;
  final RxList<AskForSupportModel> completedRequests =
      <AskForSupportModel>[].obs;
  final RxList<IndustryProfessionalModel> industryProfessionals =
      <IndustryProfessionalModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString selectedFilter = 'all'.obs;

  final nookDataController = Get.find<NookDataHomeController>();

  @override
  void onInit() {
    super.onInit();
    fetchAllSupportRequests();
  }

  Future<void> fetchAllSupportRequests() async {
    isLoading.value = true;
    try {
      final nookId = nookDataController.nookModel.value?.docID;
      if (nookId == null || nookId.isEmpty) {
        allSupportRequests.clear();
        _filterRequests();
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
            data['id'] = doc.id;
            return AskForSupportModel.fromMap(data);
          }).toList();
      _filterRequests();
    } catch (e) {
      log('Error fetching professional support requests: $e');
      allSupportRequests.clear();
      _filterRequests();
    } finally {
      isLoading.value = false;
    }
  }

  void _filterRequests() {
    approvedRequests.value =
        allSupportRequests
            .where((r) => r.adminApprovalStatus == 'approved')
            .toList();
    rejectedRequests.value =
        allSupportRequests
            .where((r) => r.adminApprovalStatus == 'rejected')
            .toList();
    ongoingRequests.value =
        allSupportRequests
            .where(
              (r) =>
                  r.adminApprovalStatus == 'approved' &&
                  r.chatStatus != 'completed',
            )
            .toList();
    completedRequests.value =
        allSupportRequests.where((r) => r.chatStatus == 'completed').toList();
  }

  void setFilter(String filter) {
    selectedFilter.value = filter;
  }

  List<AskForSupportModel> get filteredRequests {
    switch (selectedFilter.value) {
      case 'approved':
        return approvedRequests;
      case 'rejected':
        return rejectedRequests;
      case 'ongoing':
        return ongoingRequests;
      case 'completed':
        return completedRequests;
      default:
        return allSupportRequests;
    }
  }

  void refreshData() => fetchAllSupportRequests();

  Future<bool> approveSupportRequest(String requestId) async {
    try {
      final nookId = nookDataController.nookModel.value?.docID;
      if (nookId == null || nookId.isEmpty) {
        log('Error: Nook ID is null or empty');
        return false;
      }

      await FirebaseFirestore.instance
          .collection('nook')
          .doc(nookId)
          .collection('askForProfessionalSupport')
          .doc(requestId)
          .update({
            'adminApprovalStatus': 'approved',
            'adminRejectionMessage': '', // Clear any previous rejection message
          });

      // Refresh the data to reflect the changes
      await fetchAllSupportRequests();

      log('Support request approved successfully: $requestId');
      return true;
    } catch (e) {
      log('Error approving support request: $e');
      return false;
    }
  }

  Future<void> fetchIndustryProfessionals() async {
    try {
      final nookId = nookDataController.nookModel.value?.docID;
      if (nookId == null || nookId.isEmpty) {
        industryProfessionals.clear();
        return;
      }

      final snapshot =
          await FirebaseFirestore.instance
              .collection('nook')
              .doc(nookId)
              .collection('industry Professionals')
              .where('isActive', isEqualTo: true)
              .get();

      industryProfessionals.value =
          snapshot.docs.map((doc) {
            final data = doc.data();
            data['id'] = doc.id;
            return IndustryProfessionalModel.fromJson(data);
          }).toList();

      log('Fetched ${industryProfessionals.length} industry professionals');
    } catch (e) {
      log('Error fetching industry professionals: $e');
      industryProfessionals.clear();
    }
  }

  Future<bool> assignProfessionalToRequest(
    String requestId,
    String professionalId,
  ) async {
    try {
      final nookId = nookDataController.nookModel.value?.docID;
      if (nookId == null || nookId.isEmpty) {
        log('Error: Nook ID is null or empty');
        return false;
      }

      // Find the professional from the list
      final professional = industryProfessionals.firstWhere(
        (prof) => prof.id == professionalId,
        orElse: () => throw Exception('Professional not found'),
      );

      // Update the support request with professional information
      await FirebaseFirestore.instance
          .collection('nook')
          .doc(nookId)
          .collection('askForProfessionalSupport')
          .doc(requestId)
          .update({
            'assinedProfessionalId': professional.userDocumentID,
            'assinedProfessionalStatus': 'assigned',
            'assinedProfessionalImageURL': professional.profilePictureUrl ?? '',
            'assinedProfessionalemail': professional.email,
            'assinedProfessionalphone': professional.phoneNumber,
            'assinedProfessionalFcmToken':
                '', // TODO: Get FCM token if available
            'chatStatus': 'assigned', // Update chat status to assigned
          });

      // Refresh the data to reflect the changes
      await fetchAllSupportRequests();

      log(
        'Professional assigned successfully: ${professional.fullName} to request: $requestId',
      );
      return true;
    } catch (e) {
      log('Error assigning professional to request: $e');
      return false;
    }
  }
}
