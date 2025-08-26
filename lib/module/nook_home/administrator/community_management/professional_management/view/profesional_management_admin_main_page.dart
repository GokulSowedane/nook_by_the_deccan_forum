import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/industry_professional/industry_professional_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/community_management/professional_management/controller/professional_management_admin_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/community_management/professional_management/view/pending_professional_requests_page.dart';

class ProfesionalManagementAdminMainPage extends StatefulWidget {
  const ProfesionalManagementAdminMainPage({super.key});

  @override
  State<ProfesionalManagementAdminMainPage> createState() =>
      _ProfesionalManagementAdminMainPageState();
}

class _ProfesionalManagementAdminMainPageState
    extends State<ProfesionalManagementAdminMainPage> {
  late final ProfessionalManagementAdminController _controller;

  @override
  void initState() {
    super.initState();
    // Initialize the controller
    Get.put(ProfessionalManagementAdminController());
    _controller = Get.find<ProfessionalManagementAdminController>();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Professional management'),
        elevation: 0,
      ),
      body: Obx(() {
        if (_controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (_controller.error.value.isNotEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 64, color: Colors.red),
                const SizedBox(height: 16),
                Text(
                  'Error: ${_controller.error.value}',
                  style: const TextStyle(fontSize: 16),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: _controller.refreshProfessionals,
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: _controller.refreshProfessionals,
          child: Column(
            children: [
              // Header with count and pending requests button
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 3,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    // Professional count
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${_controller.professionalCount}',
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                          const Text(
                            'Total professionals',
                            style: TextStyle(fontSize: 14, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                    // Pending requests button
                    ElevatedButton.icon(
                      onPressed:
                          _controller.pendingRequestsCount > 0
                              ? () => Get.to(
                                () => const PendingProfessionalRequestsPage(),
                              )
                              : null,
                      icon: const Icon(Icons.pending_actions),
                      label: Text(
                        '${_controller.pendingRequestsCount} Pending',
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            _controller.pendingRequestsCount > 0
                                ? Colors.orange
                                : Colors.grey,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Professionals list
              Expanded(
                child:
                    _controller.allProfessionals.isEmpty
                        ? const Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.people_outline,
                                size: 64,
                                color: Colors.grey,
                              ),
                              SizedBox(height: 16),
                              Text(
                                'No professionals yet',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                'Professionals will appear here once they join',
                                style: TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                        )
                        : ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: _controller.allProfessionals.length,
                          itemBuilder: (context, index) {
                            final professional =
                                _controller.allProfessionals[index];
                            return _buildProfessionalCard(
                              context,
                              professional,
                            );
                          },
                        ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildProfessionalCard(
    BuildContext context,
    IndustryProfessionalModel professional,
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
                      'Pending',
                      style: TextStyle(
                        color: Colors.orange.shade900,
                        fontSize: 12,
                      ),
                    ),
                  ),
                if (professional.isVerified && professional.isActive)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green.shade100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'Active',
                      style: TextStyle(
                        color: Colors.green.shade900,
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

          // Expertise
          if (professional.expertise != null &&
              professional.expertise!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  const Text(
                    'Expertise',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children:
                        professional.expertise!
                            .map(
                              (expertise) => Chip(
                                label: Text(expertise),
                                backgroundColor: Colors.blue.shade50,
                              ),
                            )
                            .toList(),
                  ),
                ],
              ),
            ),

          // Action buttons for admin
          if (professional.isVerified && professional.isActive)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed:
                          () => _showDeactivationDialog(context, professional),
                      icon: const Icon(Icons.block, color: Colors.red),
                      label: const Text('Deactivate'),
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

  void _showDeactivationDialog(
    BuildContext context,
    IndustryProfessionalModel professional,
  ) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Deactivate Professional'),
            content: Text(
              'Are you sure you want to deactivate ${professional.fullName}? They will no longer be able to provide professional services.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  _controller.deactivateProfessional(professional.id!);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Deactivate'),
              ),
            ],
          ),
    );
  }
}
