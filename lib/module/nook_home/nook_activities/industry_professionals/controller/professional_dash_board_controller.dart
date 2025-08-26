import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/ask_for_help/ask_for_support_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/nook_data_home_controller.dart';
import 'package:nook_by_the_deccan_forum/module/user/controller/user_profile_controller.dart';

class ProfessionalDashBoardController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final userProfileController = Get.find<UserProfileController>();
  final nookDataController = Get.find<NookDataHomeController>();

  RxList<AskForSupportModel> assignedTasks = <AskForSupportModel>[].obs;
  RxList<AskForSupportModel> ongoingChats = <AskForSupportModel>[].obs;
  RxList<AskForSupportModel> completedTasks = <AskForSupportModel>[].obs;

  RxBool isLoadingAssigned = false.obs;
  RxBool isLoadingOngoing = false.obs;
  RxBool isLoadingCompleted = false.obs;

  String? get userId => userProfileController.userProfile.value?.userUID;
  String? get nookId => nookDataController.nookModel.value?.docID;

  @override
  void onInit() {
    super.onInit();
    fetchAll();
  }

  Future<void> fetchAll() async {
    await Future.wait([
      fetchAssignedTasks(),
      fetchOngoingChats(),
      fetchCompletedTasks(),
    ]);
  }

  Future<void> fetchAssignedTasks() async {
    if (userId == null || nookId == null) return;
    isLoadingAssigned.value = true;
    try {
      final query =
          await _firestore
              .collection('nook')
              .doc(nookId)
              .collection('askForProfessionalSupport')
              .where('assinedProfessionalId', isEqualTo: userId)
              .where('assinedProfessionalStatus', isEqualTo: 'assigned')
              .get();
      assignedTasks.value =
          query.docs
              .map((doc) => AskForSupportModel.fromMap(doc.data()))
              .toList();
    } finally {
      isLoadingAssigned.value = false;
    }
  }

  Future<void> fetchOngoingChats() async {
    if (userId == null || nookId == null) return;
    isLoadingOngoing.value = true;
    try {
      final query =
          await _firestore
              .collection('nook')
              .doc(nookId)
              .collection('askForProfessionalSupport')
              .where('assinedProfessionalId', isEqualTo: userId)
              .where('chatStatus', isEqualTo: 'ongoing')
              .get();
      ongoingChats.value =
          query.docs
              .map((doc) => AskForSupportModel.fromMap(doc.data()))
              .toList();
    } finally {
      isLoadingOngoing.value = false;
    }
  }

  Future<void> fetchCompletedTasks() async {
    if (userId == null || nookId == null) return;
    isLoadingCompleted.value = true;
    try {
      final query =
          await _firestore
              .collection('nook')
              .doc(nookId)
              .collection('askForProfessionalSupport')
              .where('assinedProfessionalId', isEqualTo: userId)
              .where('assinedProfessionalStatus', isEqualTo: 'completed')
              .get();
      completedTasks.value =
          query.docs
              .map((doc) => AskForSupportModel.fromMap(doc.data()))
              .toList();
    } finally {
      isLoadingCompleted.value = false;
    }
  }

  Future<void> updateTaskStatus(String taskId, String status) async {
    if (nookId == null) return;
    await _firestore
        .collection('nook')
        .doc(nookId)
        .collection('askForProfessionalSupport')
        .doc(taskId)
        .update({'assinedProfessionalStatus': status});
    await fetchAssignedTasks();
  }

  Future<void> acceptTask(String taskId) async {
    if (nookId == null) return;
    await _firestore
        .collection('nook')
        .doc(nookId)
        .collection('askForProfessionalSupport')
        .doc(taskId)
        .update({
          'assinedProfessionalStatus': 'accepted',
          'chatStatus': 'ongoing',
        });
    await Future.wait([fetchAssignedTasks(), fetchOngoingChats()]);
  }

  Future<void> rejectTask(String taskId) async {
    await updateTaskStatus(taskId, 'rejected');
  }
}
