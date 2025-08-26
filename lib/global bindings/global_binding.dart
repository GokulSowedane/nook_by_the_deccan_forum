import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/module/auth/controller/auth_controller.dart';
import 'package:nook_by_the_deccan_forum/module/user/controller/user_profile_controller.dart';
import 'package:nook_by_the_deccan_forum/module/user_home/controller/nook_change_controller.dart';

class GlobalBindings extends Bindings {
  @override
  void dependencies() {
    //  Get.put<FirebaseService>(FirebaseService(), permanent: true);

    Get.put<AuthController>(AuthController(), permanent: true);
    Get.put<NookChangeController>(NookChangeController(), permanent: true);
    // Initialize UserProfileController lazily with fenix so it can be recreated if disposed
    Get.lazyPut<UserProfileController>(
      () => UserProfileController(),
      fenix: true,
    );
  }
}
