import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/module/social%20media%20admin/warned%20users/controller/warned_users_controller.dart';

class WarnedUsersBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<WarnedUsersController>(() => WarnedUsersController());
  }
}
