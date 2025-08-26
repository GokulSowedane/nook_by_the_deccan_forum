import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/data/models/nook_user_model/nook_user_model.dart';

class UserProfileViewPage extends StatelessWidget {
  final NookUserModel user;
  final String nookID;

  const UserProfileViewPage({
    super.key,
    required this.user,
    required this.nookID,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text(
          user.userName.isNotEmpty ? user.userName : user.userEmail,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: ColorConstant.nookBlue,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                color: ColorConstant.nookBlue,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  // Profile image
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 4),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          spreadRadius: 2,
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ClipOval(
                      child: Container(
                        color: Colors.grey[200],
                        child: Icon(
                          Icons.person,
                          size: 60,
                          color: Colors.grey[600],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // User name
                  if (user.userName.isNotEmpty)
                    Text(
                      user.userName,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  if (user.userName.isNotEmpty) SizedBox(height: 8),

                  // User email
                  Text(
                    user.userEmail,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.white.withOpacity(0.9),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),

                  // User ID
                  Text(
                    'User ID: ${user.userUID}',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white.withOpacity(0.8),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            // User details
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Basic Information
                  _buildSectionTitle('Basic Information'),
                  const SizedBox(height: 16),

                  _buildInfoCard([
                    if (user.userName.isNotEmpty)
                      _buildInfoRow('Name', user.userName),
                    _buildInfoRow('Email', user.userEmail),
                    _buildInfoRow('User ID', user.userUID),
                    _buildInfoRow('Nook ID', user.nookID),
                    _buildInfoRow('Nook Name', user.nookName),
                    _buildInfoRow('Joined Date', _formatDate(user.timeOfJoin)),
                  ]),

                  const SizedBox(height: 24),

                  // Role Information
                  _buildSectionTitle('Role Information'),
                  const SizedBox(height: 16),

                  _buildInfoCard([
                    _buildInfoRow(
                      'Is Nook Admin',
                      user.isNookAdmin ? 'Yes' : 'No',
                    ),
                    _buildInfoRow(
                      'Is Nook Manager',
                      user.isNookManager ? 'Yes' : 'No',
                    ),
                    _buildInfoRow(
                      'Is Professional User',
                      user.isProfessionalUser ? 'Yes' : 'No',
                    ),
                    _buildInfoRow('Is Staff', user.isStaff ? 'Yes' : 'No'),
                  ]),

                  const SizedBox(height: 24),

                  // Status Information
                  _buildSectionTitle('Status Information'),
                  const SizedBox(height: 16),

                  _buildInfoCard([
                    _buildInfoRow(
                      'Is Blocked User',
                      user.isBlockedUser ? 'Yes' : 'No',
                    ),
                    _buildInfoRow(
                      'Is Warned User',
                      user.isWarnedUser ? 'Yes' : 'No',
                    ),
                  ]),

                  const SizedBox(height: 24),

                  // Actions
                  _buildSectionTitle('Actions'),
                  const SizedBox(height: 16),

                  _buildActionButtons(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }

  Widget _buildInfoCard(List<Widget> children) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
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
      child: Column(children: children),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.grey[700],
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 14, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () {
              // Navigate back to user management
              Get.back();
            },
            icon: const Icon(Icons.arrow_back),
            label: const Text('Back to User Management'),
            style: ElevatedButton.styleFrom(
              backgroundColor: ColorConstant.nookBlue,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
      ],
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} at ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }
}
