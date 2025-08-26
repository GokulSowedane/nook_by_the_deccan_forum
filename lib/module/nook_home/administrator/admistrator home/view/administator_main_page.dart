import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/community_management/community_management_admin_home/view/community_management_admin_home_page.dart';
import 'package:nook_by_the_deccan_forum/routes/app_routes.dart';

class AdministatorMainPage extends StatefulWidget {
  const AdministatorMainPage({super.key});

  @override
  State<AdministatorMainPage> createState() => _AdministatorMainPageState();
}

class _AdministatorMainPageState extends State<AdministatorMainPage> {
  @override
  Widget build(BuildContext context) {
    final List<_AdminGridItem> items = [
      _AdminGridItem('Event', Icons.event),
      _AdminGridItem('Workshop', Icons.work),
      _AdminGridItem('Meetings', Icons.meeting_room),
      _AdminGridItem('Community', Icons.group),
      _AdminGridItem('Booking History', Icons.history),
      _AdminGridItem('Payment', Icons.payment),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Administrator')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 18,
            mainAxisSpacing: 20,
            childAspectRatio: 1.1,
          ),
          itemCount: items.length,
          itemBuilder: (context, index) {
            final item = items[index];
            return GestureDetector(
              onTap: () {
                switch (item.title) {
                  case 'Event':
                    Get.toNamed(AppRoutes.administratorEventDashboard);

                    break;
                  case 'Workshop':
                    Get.toNamed(AppRoutes.administratorWorkshopDashboad);
                    break;
                  case 'Meetings':
                    Get.toNamed(AppRoutes.administratorMeetingsDashboard);
                    break;
                  case 'Community':
                    Get.to(() => CommunityManagementAdminHomePage());

                    break;
                  case 'Booking History':
                    Get.toNamed(AppRoutes.administratorBookingHistoryPage);
                    break;
                  case 'Payment':
                    // TODO: Implement Payment navigation
                    break;
                }
              },
              child: Container(
                decoration: BoxDecoration(
                  color: ColorConstant.nookBlue,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.white,
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(item.icon, color: Colors.white, size: 40),
                    const SizedBox(height: 12),
                    Text(
                      item.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _AdminGridItem {
  final String title;
  final IconData icon;
  const _AdminGridItem(this.title, this.icon);
}
