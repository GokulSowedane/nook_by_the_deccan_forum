// all_nook_tile_controller.dart
import 'package:get/get.dart';

class AllNookTileController extends GetxController {
  var isRequesting = false.obs;
  var isRequested = false.obs;

  void sendJoinRequest(Function onJoinPressed) async {
    isRequesting.value = true;
    try {
      await onJoinPressed(); // trigger your join logic
      isRequested.value = true;
    } catch (e) {
      // show error if needed
    } finally {
      isRequesting.value = false;
    }
  }
}
