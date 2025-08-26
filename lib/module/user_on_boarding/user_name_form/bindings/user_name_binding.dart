// bindings/user_name_binding.dart
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/module/user_on_boarding/user_name_form/controller/user_name_controller.dart';

class UserNameBinding implements Bindings {
  @override
  void dependencies() {
    // Use put instead of lazyPut to ensure immediate availability
    // and better lifecycle management
    Get.put(UserNameController(), permanent: false);
  }
}
