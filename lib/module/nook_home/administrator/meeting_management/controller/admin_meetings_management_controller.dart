import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/meetings/meetings_model.dart';

import '../../../../user/controller/user_profile_controller.dart';
import '../../../home/controller/nook_data_home_controller.dart';

class AdminMeetingsManagementController extends GetxController {
  final nookDataController = Get.find<NookDataHomeController>();
  final UserProfileController userProfileController =
      Get.find<UserProfileController>();

  List<MeetingsModel> meetings = [];
  RxBool isLoadingMeeting = false.obs;

  @override
  void onInit() {
    isLoadingMeeting.value = true;
    loadMeeting();
    super.onInit();
  }

  Future<void> loadMeeting() async {
    final nookId = nookDataController.nookModel.value?.docID;
    if (nookId == null || nookId.isEmpty) {
      meetings = [];

      isLoadingMeeting.value = false;
      update();
      return;
    }
    try {
      isLoadingMeeting.value = true;
      final snapshot =
          await FirebaseFirestore.instance
              .collection('nook')
              .doc(nookId)
              .collection('meetings')
              .orderBy('meetingDate', descending: true)
              .get();
      meetings =
          snapshot.docs
              .map((doc) => MeetingsModel.fromMap(doc.data()))
              .toList();
      isLoadingMeeting.value = false;
      update();
    } catch (e) {
      meetings = [];
      isLoadingMeeting.value = false;
      update();
      // Optionally handle error (e.g., log or show a message)
    }
  }
}
