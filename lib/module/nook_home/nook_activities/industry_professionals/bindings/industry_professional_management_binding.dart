import 'package:get/get.dart';

import '../controller/industry_professional_management_controller.dart';

class IndustryProfessionalManagementBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<IndustryProfessionalManagementController>(
      () => IndustryProfessionalManagementController(
        nookId: Get.arguments['nookId'],
      ),
    );
  }
}
