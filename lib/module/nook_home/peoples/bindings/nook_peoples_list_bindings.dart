import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/peoples/controller/nook_peoples_list_controller.dart';

class NookPeoplesListBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => NookPeoplesListController());
  }
}
