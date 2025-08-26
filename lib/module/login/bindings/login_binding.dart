import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/module/login/controller/login_controller.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginController>(() => LoginController());
  }
}
