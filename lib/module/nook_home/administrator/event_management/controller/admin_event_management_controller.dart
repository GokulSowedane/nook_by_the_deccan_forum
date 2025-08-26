import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import '../../../../../data/models/event/event_model.dart';
import '../../../../user/controller/user_profile_controller.dart';
import '../../../home/controller/nook_data_home_controller.dart';

class AdminEventManagementController extends GetxController {
  final nookDataController = Get.find<NookDataHomeController>();
  final UserProfileController userProfileController =
      Get.find<UserProfileController>();

  List<EventModel> events = [];
  RxBool isLoadingEvents = false.obs;

  @override
  void onInit() {
    isLoadingEvents.value = true;
    loadEvents();
    super.onInit();
  }

  Future<void> loadEvents() async {
    final nookId = nookDataController.nookModel.value?.docID;
    if (nookId == null || nookId.isEmpty) {
      events = [];
      isLoadingEvents.value = false;
      update();
      return;
    }
    try {
      isLoadingEvents.value = true;
      final snapshot =
          await FirebaseFirestore.instance
              .collection('nook')
              .doc(nookId)
              .collection('events')
              .orderBy('eventDate', descending: true)
              .get();
      events =
          snapshot.docs.map((doc) => EventModel.fromMap(doc.data())).toList();
      isLoadingEvents.value = false;
      update();
    } catch (e) {
      events = [];
      isLoadingEvents.value = false;
      update();
      // Optionally handle error (e.g., log or show a message)
    }
  }
}
