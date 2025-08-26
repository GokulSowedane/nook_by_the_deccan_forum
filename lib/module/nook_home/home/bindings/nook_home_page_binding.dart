import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/social_feeds_post_controller.dart';

class NookHomePageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SocialFeedsPostController>(() => SocialFeedsPostController());
  }
}
