import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/module/social%20media%20admin/user_management/controller/user_management_controller.dart';

class UserManagementBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UserManagementController>(() => UserManagementController());
  }
}
