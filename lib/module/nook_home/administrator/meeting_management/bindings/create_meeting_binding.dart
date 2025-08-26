import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/meeting_management/controller/create_meetings_controller.dart';

class CreateMeetingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CreateMeetingsController>(() => CreateMeetingsController());
  }
}
