import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/meeting_management/controller/admin_meetings_management_controller.dart';

class AdminMeetingsManagementBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AdminMeetingsManagementController>(
      () => AdminMeetingsManagementController(),
    );
  }
}
