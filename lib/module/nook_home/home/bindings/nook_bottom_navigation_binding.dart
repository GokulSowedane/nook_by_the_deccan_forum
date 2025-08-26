import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/module/user/controller/user_profile_controller.dart';
import 'package:nook_by_the_deccan_forum/module/user_home/controller/nook_change_controller.dart';

import '../controller/nook_bottom_navigation_bar_controller.dart';
import '../controller/nook_data_home_controller.dart';

class NookBottomNavigationBinding extends Bindings {
  @override
  void dependencies() {
    final nookId = Get.arguments['nookId'];

    // Set selected nook
    final nookChangeController = Get.put(NookChangeController());
    nookChangeController.selectCommunity(nookId);

    // Register all required controllers
    Get.put(UserProfileController(), permanent: true);
    Get.put(
      NookDataHomeController(),
      permanent: true,
    ); // ✅ THIS LINE FIXES YOUR ISSUE
    Get.put(NookBottomNavigationBarController());
  }
}
