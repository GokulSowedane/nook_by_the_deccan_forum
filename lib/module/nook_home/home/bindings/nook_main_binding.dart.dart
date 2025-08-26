// Bindings
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/nook_bottom_navigation_bar_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/nook_home_page_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/reels/controller/nook_reels_page_controller.dart';

class NookMainBinding extends Bindings {
  @override
  void dependencies() {
    // Navigation controller
    Get.lazyPut<NookBottomNavigationBarController>(
      () => NookBottomNavigationBarController(),
      fenix: true,
    );

    // Initialize all page controllers to avoid loading delays
    Get.lazyPut<NookHomePageController>(
      () => NookHomePageController(),
      fenix: true,
    );
    Get.lazyPut<NookReelsPageController>(
      () => NookReelsPageController(),
      fenix: true,
    );
  }
}
