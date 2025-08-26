import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/industry_professional/industry_professional_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/community_management/professional_management/controller/professional_management_admin_controller.dart';

class PendingProfessionalRequestsPage extends StatelessWidget {
  const PendingProfessionalRequestsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfessionalManagementAdminController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pending Professional Requests'),
        elevation: 0,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.error.value.isNotEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 64, color: Colors.red),
                const SizedBox(height: 16),
                Text(
                  'Error: ${controller.error.value}',
                  style: const TextStyle(fontSize: 16),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: controller.refreshProfessionals,
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        if (controller.pendingProfessionals.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.check_circle_outline, size: 64, color: Colors.green),
                SizedBox(height: 16),
                Text(
                  'No Pending Requests',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  'All professional requests have been processed!',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: controller.refreshProfessionals,
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: controller.pendingProfessionals.length,
            itemBuilder: (context, index) {
              final professional = controller.pendingProfessionals[index];
              return _buildProfessionalCard(context, professional, controller);
            },
          ),
        );
      }),
    );
  }

  Widget _buildProfessionalCard(
    BuildContext context,
    IndustryProfessionalModel professional,
    ProfessionalManagementAdminController controller,
  ) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with profile image and basic info
          ListTile(
            leading: CircleAvatar(
              radius: 30,
              backgroundImage:
                  professional.profilePictureUrl != null
                      ? CachedNetworkImageProvider(
                        professional.profilePictureUrl!,
                      )
                      : null,
              child:
                  professional.profilePictureUrl == null
                      ? Text(
                        professional.fullName.isNotEmpty
                            ? professional.fullName[0].toUpperCase()
                            : '?',
                        style: const TextStyle(fontSize: 20),
                      )
                      : null,
            ),
            title: Row(
              children: [
                Expanded(
                  child: Text(
                    professional.fullName,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                // Status badges
                if (!professional.isVerified)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.orange.shade100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'Pending Verification',
                      style: TextStyle(
                        color: Colors.orange.shade900,
                        fontSize: 12,
                      ),
                    ),
                  ),
                if (professional.isVerified && !professional.isActive)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.red.shade100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'Inactive',
                      style: TextStyle(
                        color: Colors.red.shade900,
                        fontSize: 12,
                      ),
                    ),
                  ),
              ],
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  professional.profession,
                  style: const TextStyle(color: Colors.blue),
                ),
                Text(
                  '${professional.designation} at ${professional.company}',
                  style: const TextStyle(color: Colors.grey),
                ),
                Text(
                  '${professional.yearsOfExperience} years of experience',
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),

          // Professional Bio
          if (professional.bio != null && professional.bio!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Bio',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(professional.bio!),
                ],
              ),
            ),

          // Contact Information
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                const Text(
                  'Contact Information',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.email, size: 16, color: Colors.grey),
                    const SizedBox(width: 8),
                    Expanded(child: Text(professional.email)),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.phone, size: 16, color: Colors.grey),
                    const SizedBox(width: 8),
                    Text(professional.phoneNumber),
                  ],
                ),
              ],
            ),
          ),

          // Action Buttons
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed:
                        () => _showApprovalDialog(
                          context,
                          professional,
                          controller,
                        ),
                    icon: const Icon(Icons.check, color: Colors.white),
                    label: const Text('Approve'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed:
                        () => _showRejectionDialog(
                          context,
                          professional,
                          controller,
                        ),
                    icon: const Icon(Icons.close, color: Colors.red),
                    label: const Text('Reject'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.red,
                      side: const BorderSide(color: Colors.red),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showApprovalDialog(
    BuildContext context,
    IndustryProfessionalModel professional,
    ProfessionalManagementAdminController controller,
  ) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Approve Professional'),
            content: Text(
              'Are you sure you want to approve ${professional.fullName} as a professional?',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  controller.approveProfessional(professional.id!);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Approve'),
              ),
            ],
          ),
    );
  }

  void _showRejectionDialog(
    BuildContext context,
    IndustryProfessionalModel professional,
    ProfessionalManagementAdminController controller,
  ) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Reject Professional'),
            content: Text(
              'Are you sure you want to reject ${professional.fullName}? This action cannot be undone.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  controller.rejectProfessional(professional.id!);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Reject'),
              ),
            ],
          ),
    );
  }
}
