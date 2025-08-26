import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/module/user_home/controller/nook_change_controller.dart';
import 'package:nook_by_the_deccan_forum/module/user_home/controller/user_dashboard_controller.dart';

class UserDashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => UserDashboardController());
    Get.lazyPut(() => NookChangeController());
  }
}
