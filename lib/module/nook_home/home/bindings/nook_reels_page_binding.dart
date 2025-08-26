import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/reels/controller/nook_reels_page_controller.dart';

class NookReelsPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NookReelsPageController>(() => NookReelsPageController());
  }
}
