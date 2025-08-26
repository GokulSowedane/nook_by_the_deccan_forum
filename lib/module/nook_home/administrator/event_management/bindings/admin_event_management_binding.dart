import 'package:get/get.dart';

import '../controller/admin_event_management_controller.dart';

class AdminEventManagementBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AdminEventManagementController>(
      () => AdminEventManagementController(),
    );
  }
}
