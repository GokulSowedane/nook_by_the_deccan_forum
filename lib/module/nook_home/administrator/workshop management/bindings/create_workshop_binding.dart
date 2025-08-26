import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/workshop%20management/controller/create_workshop_controller.dart';

class CreateWorkshopBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CreateWorkshopController>(() => CreateWorkshopController());
  }
}
