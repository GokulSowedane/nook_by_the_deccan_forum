import 'dart:developer';

import 'package:get/get.dart';

import '../../../user/controller/user_profile_controller.dart';
import 'nook_data_home_controller.dart';

class NookBottomNavigationBarController extends GetxController {
  var selectedIndex = 0.obs;
  late UserProfileController userController;
  late NookDataHomeController nookController;

  void changeTabIndex(int index) {
    selectedIndex.value = index;
  }

  @override
  void onInit() {
    super.onInit();

    userController = Get.find<UserProfileController>();
    nookController = Get.find<NookDataHomeController>();

    log("User: ${userController.userProfile.value?.firstName}");
    //log("Nook loaded: ${nookController.nookModel.value!.nookName}");

    // Wait for nook data to arrive from Firestore
    once(nookController.nookModel, (nookData) {
      if (nookData != null) {
        log("Nook loaded: ${nookData.nookName}");
      }
    });
  }
}
