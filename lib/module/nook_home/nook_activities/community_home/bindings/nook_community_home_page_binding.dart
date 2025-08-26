import 'package:get/get.dart';

import '../controller/nook_community_home_page_controller.dart';

class NookCommunityHomePageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NookCommunityHomePageController>(
      () => NookCommunityHomePageController(),
    );
  }
}
