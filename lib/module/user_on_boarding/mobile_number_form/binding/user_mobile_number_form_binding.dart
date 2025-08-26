// bindings/user_mobile_number_form_binding.dart
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/module/user_on_boarding/mobile_number_form/controller/user_mobile_number_form_controller.dart';

class UserMobileNumberFormBinding implements Bindings {
  @override
  void dependencies() {
    // Use put instead of lazyPut to ensure immediate availability
    // and better lifecycle management
    Get.put(UserMobileNumberFormController(), permanent: false);
  }
}
