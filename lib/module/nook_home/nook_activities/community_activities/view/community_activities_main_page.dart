import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/nook_data_home_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/ask_for_support/view/ask_for_support_main_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/get_support_from_admin/view/get_support_from_admin_main_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/visit_community/view/visit_community_main_page.dart';
import 'package:nook_by_the_deccan_forum/routes/app_routes.dart';

class CommunityActivitiesMainPage extends StatelessWidget {
  const CommunityActivitiesMainPage({super.key});

  @override
  Widget build(BuildContext context) {
    final nookDataController = Get.find<NookDataHomeController>();

    return Scaffold(
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Card(
              color: Colors.blue.shade50,
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: const Icon(Icons.business_center, color: Colors.blue),
                title: const Text(
                  'Industry professionals',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: const Text('Create your professional account'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                onTap: () {
                  final nookId = nookDataController.nookModel.value?.docID;
                  print(
                    'Navigating to industry professionals with nookId: $nookId',
                  );
                  if (nookId == null) {
                    print('Warning: nookId is null!');
                    Get.snackbar(
                      'Error',
                      'No nook selected. Please select a nook first.',
                      snackPosition: SnackPosition.BOTTOM,
                    );
                    return;
                  }
                  Get.toNamed(
                    AppRoutes.industryProfessionalsPage,
                    arguments: {'nookId': nookId},
                  );
                },
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.forum),
            title: const Text('Visit community'),
            onTap: () {
              Get.to(() => VisitCommunityMainPage());
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.support_agent),
            title: const Text('Get support from professionals'),
            onTap: () {
              Get.to(() => AskForSupportMainPage());
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.admin_panel_settings),
            title: const Text('Get support from admin'),
            onTap: () {
              Get.to(() => GetSupportFromAdminMainPage());
            },
          ),
          const Divider(),
        ],
      ),
    );
  }
}

class _CommunityTab extends StatelessWidget {
  const _CommunityTab();

  @override
  Widget build(BuildContext context) {
    // Placeholder for a list of community posts
    return ListView.builder(
      itemCount: 5, // Replace with your posts count
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Community Post Title #$index',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                const Text(
                  'This is a sample post. Users can share thoughts, facts, or general knowledge here.',
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.thumb_up_alt_outlined),
                      onPressed: () {}, // Like action
                    ),
                    const Text('Like'),
                    const SizedBox(width: 16),
                    IconButton(
                      icon: const Icon(Icons.comment_outlined),
                      onPressed: () {}, // Comment action
                    ),
                    const Text('Comment'),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _MyRequestsTab extends StatelessWidget {
  const _MyRequestsTab();

  @override
  Widget build(BuildContext context) {
    // Placeholder for a list of user requests
    return ListView.builder(
      itemCount: 2, // Replace with your requests count
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Request #$index',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                const Text(
                  'I am looking for an expert advocate. Please let me connect with an advocate to solve my xyz problems.',
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.pending_actions, color: Colors.orange),
                    const SizedBox(width: 8),
                    const Text('Pending'),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
