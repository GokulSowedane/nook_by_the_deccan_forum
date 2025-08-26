import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/data/models/user/user_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/peoples/controller/nook_peoples_list_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/peoples/view/nook_people_detailed_view_page.dart';

class NookPeopleListMainPage extends StatelessWidget {
  const NookPeopleListMainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<NookPeoplesListController>(
      init: NookPeoplesListController(),
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(title: const Text('Nook Members'), elevation: 0),

          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search users...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 0,
                      horizontal: 16,
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: const BorderSide(
                        width: 0.5,
                        color: Colors.red,
                      ),
                      borderRadius: BorderRadius.circular(30.0),
                    ),

                    enabledBorder: OutlineInputBorder(
                      borderSide: const BorderSide(
                        width: 2,
                        color: Color(0xFFf4f4f4),
                      ),
                      borderRadius: BorderRadius.circular(30.0),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: const BorderSide(
                        width: 2,
                        color: Color(0xFFf4f4f4),
                      ),
                      borderRadius: BorderRadius.circular(30.0),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onChanged: (value) => controller.searchQuery.value = value,
                ),
              ),
              Expanded(
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (controller.filteredUsers.isEmpty) {
                    return const Center(child: Text('No users found.'));
                  }
                  return ListView.separated(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    itemCount: controller.filteredUsers.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final user = controller.filteredUsers[index];
                      return _UserCard(user: user);
                    },
                  );
                }),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _UserCard extends StatelessWidget {
  final UserProfileModel user;
  const _UserCard({required this.user});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      color: Colors.white,
      child: ListTile(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => NookPeopleDetailedViewPage(user: user),
            ),
          );
        },
        leading: CircleAvatar(
          radius: 28,
          backgroundColor: ColorConstant.nookBlue.withOpacity(0.1),
          backgroundImage:
              (user.userImageURL != null && user.userImageURL!.isNotEmpty)
                  ? NetworkImage(user.userImageURL!)
                  : null,
          child:
              (user.userImageURL == null || user.userImageURL!.isEmpty)
                  ? const Icon(Icons.person, size: 32, color: Colors.grey)
                  : null,
        ),
        title: Text(
          '${user.firstName ?? ''} ${user.lastName ?? ''}',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (user.emailId != null && user.emailId!.isNotEmpty)
              Text(user.emailId!, style: const TextStyle(fontSize: 13)),
            if (user.profession != null && user.profession!.isNotEmpty)
              Text(
                user.profession!,
                style: const TextStyle(fontSize: 13, color: Colors.black54),
              ),
          ],
        ),
        trailing:
            user.isAdmin == true
                ? Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: ColorConstant.nookBlue,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'Admin',
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                )
                : null,
      ),
    );
  }
}
