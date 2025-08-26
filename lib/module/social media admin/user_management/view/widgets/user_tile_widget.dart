import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/data/models/nook_user_model/nook_user_model.dart';
import 'package:nook_by_the_deccan_forum/module/social%20media%20admin/user_management/controller/user_management_controller.dart';

class UserTileWidget extends StatelessWidget {
  final NookUserModel user;
  final String nookID;
  final VoidCallback? onViewProfile;

  const UserTileWidget({
    super.key,
    required this.user,
    required this.nookID,
    this.onViewProfile,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<UserManagementController>();
    final userType = controller.getUserType(user);
    final userTypeColor = controller.getUserTypeColor(userType);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User header with avatar and basic info
            Row(
              children: [
                // User avatar with proper implementation
                _buildUserAvatar(user, userTypeColor),
                const SizedBox(width: 16),

                // User basic info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              user.userName,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: userTypeColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: userTypeColor.withOpacity(0.3),
                                width: 1,
                              ),
                            ),
                            child: Text(
                              userType,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: userTypeColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Email: ${user.userEmail}',
                        style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        'Joined: ${_formatDate(user.timeOfJoin)}',
                        style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // User additional details
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _buildDetailItem(
                      icon: Icons.admin_panel_settings,
                      label: 'Admin',
                      value: user.isNookAdmin ? 'Yes' : 'No',
                      color: user.isNookAdmin ? Colors.red : Colors.grey,
                    ),
                  ),
                  Expanded(
                    child: _buildDetailItem(
                      icon: Icons.manage_accounts,
                      label: 'Manager',
                      value: user.isNookManager ? 'Yes' : 'No',
                      color: user.isNookManager ? Colors.orange : Colors.grey,
                    ),
                  ),
                  Expanded(
                    child: _buildDetailItem(
                      icon: Icons.work,
                      label: 'Professional',
                      value: user.isProfessionalUser ? 'Yes' : 'No',
                      color:
                          user.isProfessionalUser ? Colors.purple : Colors.grey,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Action buttons
            Row(
              children: [
                // View Profile button
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: onViewProfile,
                    icon: const Icon(Icons.visibility, size: 18),
                    label: const Text('View Profile'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ColorConstant.nookBlue,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 8),

                // More actions dropdown
                PopupMenuButton<String>(
                  icon: Icon(Icons.more_vert, color: Colors.grey[600]),
                  onSelected: (value) => _handleAction(value, controller),
                  itemBuilder: (context) => _buildActionMenu(userType),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  Widget _buildUserAvatar(NookUserModel user, Color userTypeColor) {
    // Check if user has a valid image URL
    final hasValidImage =
        user.userimage.isNotEmpty &&
        user.userimage != 'null' &&
        user.userimage.startsWith('http');

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(30),
        onTap: onViewProfile,
        child: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: userTypeColor.withOpacity(0.3), width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                spreadRadius: 1,
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: ClipOval(
            child:
                hasValidImage
                    ? CachedNetworkImage(
                      imageUrl: user.userimage,
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                      placeholder:
                          (context, url) => Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              color: Colors.grey[100],
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      userTypeColor,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Loading...',
                                    style: TextStyle(
                                      fontSize: 8,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                      errorWidget:
                          (context, url, error) =>
                              _buildFallbackAvatar(user, userTypeColor),
                    )
                    : _buildFallbackAvatar(user, userTypeColor),
          ),
        ),
      ),
    );
  }

  Widget _buildFallbackAvatar(NookUserModel user, Color userTypeColor) {
    // Extract initials from user name
    final nameParts = user.userName.trim().split(' ');
    String initials = '';

    if (nameParts.isNotEmpty) {
      if (nameParts.length == 1) {
        initials =
            nameParts[0].isNotEmpty ? nameParts[0][0].toUpperCase() : '?';
      } else {
        initials =
            '${nameParts[0][0].toUpperCase()}${nameParts[1][0].toUpperCase()}';
      }
    } else {
      initials = '?';
    }

    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        color: userTypeColor.withOpacity(0.15),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: userTypeColor.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Center(
        child: Text(
          initials,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: userTypeColor,
            shadows: [
              Shadow(
                color: Colors.black.withOpacity(0.1),
                offset: const Offset(0, 1),
                blurRadius: 2,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailItem({
    required IconData icon,
    required String label,
    required String value,
    Color? color,
  }) {
    return Row(
      children: [
        Icon(icon, size: 16, color: color ?? Colors.grey[600]),
        const SizedBox(width: 4),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.grey[500],
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: 12,
                  color: color ?? Colors.grey[700],
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }

  List<PopupMenuEntry<String>> _buildActionMenu(String userType) {
    final List<PopupMenuEntry<String>> items = [];

    // Promote/Demote manager
    if (userType == 'User') {
      items.add(
        const PopupMenuItem<String>(
          value: 'promote',
          child: Row(
            children: [
              Icon(Icons.arrow_upward, size: 18),
              SizedBox(width: 8),
              Text('Promote to Manager'),
            ],
          ),
        ),
      );
    } else if (userType == 'Manager') {
      items.add(
        const PopupMenuItem<String>(
          value: 'demote',
          child: Row(
            children: [
              Icon(Icons.arrow_downward, size: 18),
              SizedBox(width: 8),
              Text('Demote to User'),
            ],
          ),
        ),
      );
    }

    // Warn/Unwarn user
    if (userType == 'Warned') {
      items.add(
        const PopupMenuItem<String>(
          value: 'unwarn',
          child: Row(
            children: [
              Icon(Icons.warning_amber, size: 18),
              SizedBox(width: 8),
              Text('Remove Warning'),
            ],
          ),
        ),
      );
    } else {
      items.add(
        const PopupMenuItem<String>(
          value: 'warn',
          child: Row(
            children: [
              Icon(Icons.warning, size: 18),
              SizedBox(width: 8),
              Text('Warn User'),
            ],
          ),
        ),
      );
    }

    // Block/Unblock user
    if (userType == 'Blocked') {
      items.add(
        const PopupMenuItem<String>(
          value: 'unblock',
          child: Row(
            children: [
              Icon(Icons.lock_open, size: 18),
              SizedBox(width: 8),
              Text('Unblock User'),
            ],
          ),
        ),
      );
    } else {
      items.add(
        const PopupMenuItem<String>(
          value: 'block',
          child: Row(
            children: [
              Icon(Icons.block, size: 18),
              SizedBox(width: 8),
              Text('Block User'),
            ],
          ),
        ),
      );
    }

    // Delete user
    items.add(
      const PopupMenuItem<String>(
        value: 'delete',
        child: Row(
          children: [
            Icon(Icons.delete, size: 18, color: Colors.red),
            SizedBox(width: 8),
            Text('Remove from Nook', style: TextStyle(color: Colors.red)),
          ],
        ),
      ),
    );

    return items;
  }

  void _handleAction(String action, UserManagementController controller) {
    switch (action) {
      case 'promote':
        _showConfirmationDialog(
          'Promote User',
          'Are you sure you want to promote this user to manager?',
          () => controller.promoteToManager(user.userUID, nookID),
        );
        break;
      case 'demote':
        _showConfirmationDialog(
          'Demote Manager',
          'Are you sure you want to demote this manager to user?',
          () => controller.demoteToUser(user.userUID, nookID),
        );
        break;
      case 'warn':
        _showConfirmationDialog(
          'Warn User',
          'Are you sure you want to warn this user?',
          () => controller.toggleUserWarning(user.userUID, nookID, true),
        );
        break;
      case 'unwarn':
        _showConfirmationDialog(
          'Remove Warning',
          'Are you sure you want to remove the warning from this user?',
          () => controller.toggleUserWarning(user.userUID, nookID, false),
        );
        break;
      case 'block':
        _showConfirmationDialog(
          'Block User',
          'Are you sure you want to block this user?',
          () => controller.toggleUserBlock(user.userUID, nookID, true),
        );
        break;
      case 'unblock':
        _showConfirmationDialog(
          'Unblock User',
          'Are you sure you want to unblock this user?',
          () => controller.toggleUserBlock(user.userUID, nookID, false),
        );
        break;
      case 'delete':
        _showConfirmationDialog(
          'Remove User',
          'Are you sure you want to remove this user from this nook? This action cannot be undone.',
          () => controller.deleteUser(user.userUID, nookID),
          isDestructive: true,
        );
        break;
    }
  }

  void _showConfirmationDialog(
    String title,
    String message,
    VoidCallback onConfirm, {
    bool isDestructive = false,
  }) {
    Get.dialog(
      AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              Get.back();
              onConfirm();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor:
                  isDestructive ? Colors.red : ColorConstant.nookBlue,
              foregroundColor: Colors.white,
            ),
            child: Text(isDestructive ? 'Remove' : 'Confirm'),
          ),
        ],
      ),
    );
  }
}
