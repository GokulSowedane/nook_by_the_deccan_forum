import 'package:get/get.dart';

class NookChangeController extends GetxController {
  final RxString selectedNookID = ''.obs;

  void selectCommunity(String communityId) {
    selectedNookID.value = communityId;
  }

  String get currentCommunityId => selectedNookID.value;
}
