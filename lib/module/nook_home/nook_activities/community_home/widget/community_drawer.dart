import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/booking_history/event_booking/view/event_booking_main_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/booking_history/meeting_booking/view/meeting_booking_main_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/booking_history/workshop_booking/view/workshop_booking_main_page.dart'
    show WorkshopBookingMainPage;

Widget communityDrawer() {
  return Drawer(
    backgroundColor: Colors.white,
    child: ListView(
      padding: EdgeInsets.zero,
      children: [
        const DrawerHeader(
          decoration: BoxDecoration(color: Colors.white),
          child: Text(
            'Nook Menu',
            style: TextStyle(color: Colors.black, fontSize: 24),
          ),
        ),
        ListTile(
          leading: const Icon(Icons.event),
          title: const Text('Event booking'),
          onTap: () {
            Get.to(() => EventBookingMainPage());
          },
        ),
        ListTile(
          leading: const Icon(Icons.work),
          title: const Text('Workshop booking'),
          onTap: () {
            // Navigate to workshop booking
            Get.to(() => WorkshopBookingMainPage());
          },
        ),
        ListTile(
          leading: const Icon(Icons.meeting_room),
          title: const Text('Meeting booking'),
          onTap: () {
            Get.to(() => MeetingBookingMainPage());
          },
        ),
        ListTile(
          leading: const Icon(Icons.payment),
          title: const Text('Payment history'),
          onTap: () {
            // Navigate to payment history
          },
        ),
      ],
    ),
  );
}
