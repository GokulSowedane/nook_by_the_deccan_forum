// bindings/image_upload_binding.dart
import 'package:get/get.dart';

import '../controller/user_profile_picture_form_controller.dart';

class UserProfilePictureFormBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => UserProfilePictureFormController());
  }
}
