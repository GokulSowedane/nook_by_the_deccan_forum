import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/workshop/workshop_model.dart';

import '../../../../user/controller/user_profile_controller.dart';
import '../../../home/controller/nook_data_home_controller.dart';

class AdminWorkshopManagementController extends GetxController {
  final nookDataController = Get.find<NookDataHomeController>();
  final UserProfileController userProfileController =
      Get.find<UserProfileController>();

  List<WorkshopModel> workshops = [];
  RxBool isLoadingWorkshop = false.obs;

  @override
  void onInit() {
    isLoadingWorkshop.value = true;
    loadWorkshop();
    super.onInit();
  }

  Future<void> loadWorkshop() async {
    final nookId = nookDataController.nookModel.value?.docID;
    if (nookId == null || nookId.isEmpty) {
      workshops = [];
      isLoadingWorkshop.value = false;
      update();
      return;
    }
    try {
      isLoadingWorkshop.value = true;
      final snapshot =
          await FirebaseFirestore.instance
              .collection('nook')
              .doc(nookId)
              .collection('workshops')
              .orderBy('workshopDate', descending: true)
              .get();
      workshops =
          snapshot.docs
              .map((doc) => WorkshopModel.fromMap(doc.data()))
              .toList();
      isLoadingWorkshop.value = false;
      update();
    } catch (e) {
      workshops = [];
      isLoadingWorkshop.value = false;
      update();
      // Optionally handle error (e.g., log or show a message)
    }
  }
}
