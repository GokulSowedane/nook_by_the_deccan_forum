import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/module/social%20media%20admin/post_management/controller/post_reports_controller.dart';

class PostReportsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PostReportsController>(() => PostReportsController());
  }
}
