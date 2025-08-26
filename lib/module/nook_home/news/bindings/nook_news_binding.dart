import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/news/controller/nook_news_controller.dart';

class NookNewsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NookNewsController>(() => NookNewsController());
  }
}
