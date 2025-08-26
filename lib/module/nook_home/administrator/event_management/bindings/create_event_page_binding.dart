import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/event_management/controller/create_event_controller.dart'
    show CreateEventController;

class CreateEventPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CreateEventController>(() => CreateEventController());
  }
}
