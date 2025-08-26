import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:nook_by_the_deccan_forum/module/social%20media%20admin/banned%20users/view/banned_user_listing_main_page.dart';
import 'package:nook_by_the_deccan_forum/module/social%20media%20admin/post_management/view/post_reports_list_page.dart';
import 'package:nook_by_the_deccan_forum/module/social%20media%20admin/user_management/view/user_management_main_page.dart';
import 'package:nook_by_the_deccan_forum/module/social%20media%20admin/warned%20users/view/warned_users_main_page.dart';

class SocialMediaManagaementMainPage extends StatefulWidget {
  final String nookID;
  const SocialMediaManagaementMainPage({super.key, required this.nookID});

  @override
  State<SocialMediaManagaementMainPage> createState() =>
      _SocialMediaManagaementMainPageState();
}

class _SocialMediaManagaementMainPageState
    extends State<SocialMediaManagaementMainPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Social media management'),

        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16.0,
          mainAxisSpacing: 16.0,
          children: [
            _buildGridTile(
              title: 'Active users & \nPending requests',
              icon: Icons.people,
              color: Colors.blue,
              onTap: () {
                Get.to(() => UserManagementMainPage(nookID: widget.nookID));
              },
            ),
            _buildGridTile(
              title: 'Post management',
              icon: Icons.post_add,
              color: Colors.green,
              onTap: () {
                Get.to(() => PostReportsListPage(nookID: widget.nookID));
              },
            ),
            _buildGridTile(
              title: 'Banned users',
              icon: Icons.person_off,
              color: Colors.red[900]!,
              onTap: () {
                Get.to(() => BannedUserListingMainPage(nookId: widget.nookID));
              },
            ),
            _buildGridTile(
              title: 'Warned users',
              icon: Icons.personal_injury_sharp,
              color: Colors.yellow[900]!,
              onTap: () {
                Get.to(() => WarnedUsersMainPage(nookId: widget.nookID));
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGridTile({
    required String title,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.0),
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(color: color.withOpacity(0.3), width: 1.0),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 40.0, color: color),
            ),
            const SizedBox(height: 12.0),
            Text(
              title,
              style: TextStyle(
                fontSize: 16.0,
                fontWeight: FontWeight.w600,
                color: color,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
