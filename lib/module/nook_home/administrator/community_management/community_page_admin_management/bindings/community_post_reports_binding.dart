import 'package:get/get.dart';

import '../controller/community_post_reports_controller.dart';

class CommunityPostReportsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CommunityPostReportsController>(
      () => CommunityPostReportsController(),
    );
  }
}
