import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/community_management/community_admin_support/view/community_admin_support_main_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/community_management/community_page_admin_management/view/community_page_admin_management_main_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/community_management/community_professional_support_management/view/community_professional_support_management_main_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/community_management/professional_management/view/profesional_management_admin_main_page.dart';

class CommunityManagementAdminHomePage extends StatefulWidget {
  const CommunityManagementAdminHomePage({super.key});

  @override
  State<CommunityManagementAdminHomePage> createState() =>
      _CommunityManagementAdminHomePageState();
}

class _CommunityManagementAdminHomePageState
    extends State<CommunityManagementAdminHomePage> {
  @override
  Widget build(BuildContext context) {
    final List<_AdminGridItem> items = [
      _AdminGridItem('Professional\n accounts\nmanagement', Icons.event),
      _AdminGridItem('Community\nmanagement', Icons.work),
      _AdminGridItem('Professional\nsupport\nmanagement', Icons.meeting_room),
      _AdminGridItem('Admin\nsupport\nmanagement', Icons.group),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Community management')),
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
                  case 'Professional\n accounts\nmanagement':
                    Get.to(() => ProfesionalManagementAdminMainPage());
                    break;
                  case 'Community\nmanagement':
                    Get.to(() => CommunityPageAdminManagementMainPage());
                    break;
                  case 'Professional\nsupport\nmanagement':
                    Get.to(
                      () => CommunityProfessionalSupportManagementMainPage(),
                    );
                    break;
                  case 'Admin\nsupport\nmanagement':
                    Get.to(() => CommunityAdminSupportMainPage());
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
