import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/community_management/community_admin_support/controller/community_admin_support_controller.dart';

class CommunityAdminSupportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CommunityAdminSupportController>(
      () => CommunityAdminSupportController(),
    );
  }
}
