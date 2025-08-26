import 'package:get/get.dart';

import '../controller/professional_management_admin_controller.dart';

class ProfessionalManagementAdminBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProfessionalManagementAdminController>(
      () => ProfessionalManagementAdminController(),
    );
  }
}
