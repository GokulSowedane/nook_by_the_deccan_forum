// bindings/nook_creation_binding.dart
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/module/user_home/controller/user_nook_creation_controller.dart';

class UserNookCreationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UserNookCreationController>(() => UserNookCreationController());
  }
}
