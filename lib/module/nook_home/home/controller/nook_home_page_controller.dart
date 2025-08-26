import 'package:get/get.dart';

class NookHomePageController extends GetxController {
  late final String nookID;
  @override
  void onInit() {
    super.onInit();
    nookID = Get.arguments['communityId'];

    //  RxList<NookModel> yourNooks = <NookModel>[].obs;
  }
}
