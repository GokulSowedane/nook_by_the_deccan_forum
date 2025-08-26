import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/community_management/booking_histroy_admin/controller/admin_booking_history_controller.dart';

class AdminBookingHistoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AdminBookingHistoryController>(
      () => AdminBookingHistoryController(),
    );
  }
}
