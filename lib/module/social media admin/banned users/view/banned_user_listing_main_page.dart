import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/core/widgets/network_cache_image_widget.dart';
import 'package:nook_by_the_deccan_forum/data/models/user/user_model.dart';
import 'package:nook_by_the_deccan_forum/module/social%20media%20admin/banned%20users/controller/banned_users_controller.dart';

class BannedUserListingMainPage extends StatefulWidget {
  final String nookId;

  const BannedUserListingMainPage({super.key, required this.nookId});

  @override
  State<BannedUserListingMainPage> createState() =>
      _BannedUserListingMainPageState();
}

class _BannedUserListingMainPageState extends State<BannedUserListingMainPage> {
  final BannedUsersController controller = Get.put(BannedUsersController());

  @override
  void initState() {
    super.initState();
    controller.loadBannedUsers(widget.nookId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Banned users '),
        elevation: 0,
        actions: [
          Obx(() {
            return IconButton(
              onPressed:
                  controller.isLoading.value
                      ? null
                      : () => controller.refreshBannedUsers(),
              icon:
                  controller.isLoading.value
                      ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                      )
                      : const Icon(Icons.refresh),
              tooltip: 'Refresh banned users',
            );
          }),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: ColorConstant.nookBlue),
          );
        }

        if (controller.bannedUsers.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.people_outline, size: 80, color: Colors.grey[400]),
                const SizedBox(height: 16),
                Text(
                  'No banned users found',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'All users in this nook are currently active',
                  style: TextStyle(fontSize: 14, color: Colors.grey[500]),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: controller.refreshBannedUsers,
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: controller.bannedUsers.length,
            itemBuilder: (context, index) {
              final user = controller.bannedUsers[index];
              return _buildBannedUserCard(user);
            },
          ),
        );
      }),
    );
  }

  Widget _buildBannedUserCard(UserProfileModel user) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // User Profile Image
            user.userImageURL != null && user.userImageURL!.isNotEmpty
                ? NetworkCacheImageWidget(
                  networkImageUrl: user.userImageURL!,
                  width: 60,
                  height: 60,
                  radius: 30,
                )
                : CircleAvatar(
                  radius: 30,
                  backgroundColor: ColorConstant.lightSilver,
                  child: Icon(Icons.person, size: 30, color: Colors.grey[600]),
                ),
            const SizedBox(width: 16),

            // User Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${user.firstName ?? ''} ${user.lastName ?? ''}'
                            .trim()
                            .isEmpty
                        ? 'Unknown User'
                        : '${user.firstName ?? ''} ${user.lastName ?? ''}'
                            .trim(),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  if (user.profession != null && user.profession!.isNotEmpty)
                    Text(
                      user.profession!,
                      style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                    ),
                  const SizedBox(height: 4),
                  if (user.emailId != null && user.emailId!.isNotEmpty)
                    Text(
                      user.emailId!,
                      style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                    ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: ColorConstant.watermelonRed.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: ColorConstant.watermelonRed.withOpacity(0.3),
                      ),
                    ),
                    child: Text(
                      'BANNED',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: ColorConstant.watermelonRed,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Remove Ban Button
            Obx(() {
              return ElevatedButton(
                onPressed:
                    controller.isRemovingBan.value
                        ? null
                        : () => _showRemoveBanDialog(user),
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorConstant.nookBlue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                ),
                child:
                    controller.isRemovingBan.value
                        ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                          ),
                        )
                        : const Text(
                          'Remove Ban',
                          style: TextStyle(fontSize: 12),
                        ),
              );
            }),
          ],
        ),
      ),
    );
  }

  void _showRemoveBanDialog(UserProfileModel user) {
    final userName =
        '${user.firstName ?? ''} ${user.lastName ?? ''}'.trim().isEmpty
            ? 'Unknown User'
            : '${user.firstName ?? ''} ${user.lastName ?? ''}'.trim();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Remove Ban',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: ColorConstant.nookBlue,
            ),
          ),
          content: Text(
            'Are you sure you want to remove the ban for $userName? They will be able to access the nook again.',
            style: const TextStyle(fontSize: 16),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                controller.removeBan(user.userUID!);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorConstant.nookBlue,
                foregroundColor: Colors.white,
              ),
              child: const Text('Remove Ban'),
            ),
          ],
        );
      },
    );
  }
}
