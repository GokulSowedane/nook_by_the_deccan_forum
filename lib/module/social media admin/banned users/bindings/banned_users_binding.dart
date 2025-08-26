import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/module/social%20media%20admin/banned%20users/controller/banned_users_controller.dart';

class BannedUsersBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BannedUsersController>(() => BannedUsersController());
  }
}
