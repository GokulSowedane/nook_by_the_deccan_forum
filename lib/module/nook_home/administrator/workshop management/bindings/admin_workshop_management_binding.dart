import 'package:get/get.dart';

import '../controller/admin_workshop_management_controller.dart';

class AdminWorkshopManagementBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AdminWorkshopManagementController>(
      () => AdminWorkshopManagementController(),
    );
  }
}
