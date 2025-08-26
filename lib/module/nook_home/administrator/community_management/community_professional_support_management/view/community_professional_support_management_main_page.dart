import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/data/models/ask_for_help/ask_for_support_model.dart';
import 'package:nook_by_the_deccan_forum/data/models/industry_professional/industry_professional_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/community_management/community_professional_support_management/controller/community_professional_support_management_controller.dart';

class CommunityProfessionalSupportManagementMainPage extends StatefulWidget {
  const CommunityProfessionalSupportManagementMainPage({super.key});

  @override
  State<CommunityProfessionalSupportManagementMainPage> createState() =>
      _CommunityProfessionalSupportManagementMainPageState();
}

class _CommunityProfessionalSupportManagementMainPageState
    extends State<CommunityProfessionalSupportManagementMainPage> {
  final CommunityProfessionalSupportManagementController controller = Get.put(
    CommunityProfessionalSupportManagementController(),
  );

  Widget _buildFilterTabs() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            _buildFilterChip('All', 'all'),
            const SizedBox(width: 8),
            _buildFilterChip('Approved', 'approved'),
            const SizedBox(width: 8),
            _buildFilterChip('Rejected', 'rejected'),
            const SizedBox(width: 8),
            _buildFilterChip('Ongoing', 'ongoing'),
            const SizedBox(width: 8),
            _buildFilterChip('Completed', 'completed'),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label, String value) {
    return Obx(
      () => FilterChip(
        label: Text(label),
        selected: controller.selectedFilter.value == value,
        onSelected: (selected) {
          if (selected) controller.setFilter(value);
        },
        selectedColor: Colors.blue.withOpacity(0.2),
        checkmarkColor: Colors.blue,
      ),
    );
  }

  Widget _buildSampleRequestTile({
    required String userName,
    required String userImageUrl,
    required DateTime createdAt,
    required String typeOfProfessionalNeeded,
    required String postContent,
    required String status,
    required Color statusColor,
    String? assignedProfessionalName,
    String? assignedProfessionalEmail,
    String? assignedProfessionalImageUrl,
    bool showAssignButton = false,
    String? requestId,
    VoidCallback? onReject,
  }) {
    final date =
        "${createdAt.day.toString().padLeft(2, '0')} / ${createdAt.month.toString().padLeft(2, '0')} / ${createdAt.year}";
    final time =
        "${createdAt.hour.toString().padLeft(2, '0')}:${createdAt.minute.toString().padLeft(2, '0')}";
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundImage:
                      userImageUrl.isNotEmpty
                          ? NetworkImage(userImageUrl)
                          : null,
                  backgroundColor: Colors.grey[200],
                  child:
                      userImageUrl.isEmpty
                          ? const Icon(
                            Icons.person,
                            color: Colors.grey,
                            size: 32,
                          )
                          : null,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        userName,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '$date  |  $time',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: statusColor),
                  ),
                  child: Text(
                    status,
                    style: TextStyle(
                      color: statusColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                const Text(
                  'Sample',
                  style: TextStyle(
                    color: Colors.orange,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              typeOfProfessionalNeeded,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
            ),
            const SizedBox(height: 6),
            Text(
              postContent,
              style: const TextStyle(fontSize: 14, color: Colors.black87),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    typeOfProfessionalNeeded,
                    style: TextStyle(
                      color: statusColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (assignedProfessionalName != null &&
                assignedProfessionalName.isNotEmpty)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 16,
                        backgroundImage:
                            assignedProfessionalImageUrl != null &&
                                    assignedProfessionalImageUrl.isNotEmpty
                                ? NetworkImage(assignedProfessionalImageUrl)
                                : null,
                        backgroundColor: Colors.grey[300],
                        child:
                            (assignedProfessionalImageUrl == null ||
                                    assignedProfessionalImageUrl.isEmpty)
                                ? const Icon(
                                  Icons.person,
                                  size: 16,
                                  color: Colors.grey,
                                )
                                : null,
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            assignedProfessionalName,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              )
            else if (showAssignButton)
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        _showAssignProfessionalBottomSheet(
                          context,
                          requestId ?? '',
                        );
                      },
                      icon: const Icon(Icons.person_add_alt_1),
                      label: const Text('Assign Professional'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ColorConstant.nookBlue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed:
                          onReject ??
                          () {
                            _showRejectDialog(context);
                          },
                      icon: const Icon(Icons.cancel_outlined),
                      label: const Text('Reject with Message'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  void _showRejectDialog(BuildContext context) {
    final messageController = TextEditingController();
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Reject Request'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Please provide a reason for rejecting this request. This message will be sent to the user.',
                  style: TextStyle(fontSize: 14),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: messageController,
                  decoration: const InputDecoration(
                    labelText: 'Rejection Reason',
                    hintText: 'Enter the reason for rejection...',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 3,
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () {
                  if (messageController.text.trim().isNotEmpty) {
                    // TODO: Implement reject functionality
                    // controller.rejectRequest(requestId, messageController.text.trim());
                    Navigator.of(context).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Request rejected: ${messageController.text.trim()}',
                        ),
                        backgroundColor: Colors.red,
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Please provide a rejection reason'),
                        backgroundColor: Colors.white,
                      ),
                    );
                  }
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

  void _showAssignProfessionalBottomSheet(
    BuildContext context,
    String requestId,
  ) {
    String? selectedProfessionalId;
    String? selectedProfessionalName;
    final searchController = TextEditingController();

    // Fetch industry professionals when bottom sheet opens
    controller.fetchIndustryProfessionals();

    List<IndustryProfessionalModel> filteredProfessionals = [];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder:
          (context) => StatefulBuilder(
            builder: (context, setState) {
              return Obx(() {
                // Initialize filtered professionals with all professionals
                if (filteredProfessionals.isEmpty &&
                    controller.industryProfessionals.isNotEmpty) {
                  filteredProfessionals =
                      controller.industryProfessionals.toList();
                }

                return Container(
                  height: MediaQuery.of(context).size.height * 0.8,
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Assign Professional',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          IconButton(
                            onPressed: () => Navigator.of(context).pop(),
                            icon: const Icon(Icons.close),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Search bar
                      TextField(
                        controller: searchController,
                        decoration: InputDecoration(
                          hintText: 'Search professionals...',
                          prefixIcon: const Icon(Icons.search),
                          suffixIcon:
                              searchController.text.isNotEmpty
                                  ? IconButton(
                                    icon: const Icon(Icons.clear),
                                    onPressed: () {
                                      searchController.clear();
                                      setState(() {
                                        filteredProfessionals =
                                            controller.industryProfessionals
                                                .toList();
                                        selectedProfessionalId = null;
                                        selectedProfessionalName = null;
                                      });
                                    },
                                  )
                                  : null,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          filled: true,
                          fillColor: Colors.grey[100],
                        ),
                        onChanged: (value) {
                          setState(() {
                            if (value.isEmpty) {
                              filteredProfessionals =
                                  controller.industryProfessionals.toList();
                            } else {
                              filteredProfessionals =
                                  controller.industryProfessionals.where((
                                    professional,
                                  ) {
                                    final name =
                                        professional.fullName.toLowerCase();
                                    final profession =
                                        professional.profession.toLowerCase();
                                    final company =
                                        professional.company.toLowerCase();
                                    final searchQuery = value.toLowerCase();

                                    return name.contains(searchQuery) ||
                                        profession.contains(searchQuery) ||
                                        company.contains(searchQuery);
                                  }).toList();
                            }
                            // Reset selection when search changes
                            selectedProfessionalId = null;
                            selectedProfessionalName = null;
                          });
                        },
                      ),
                      const SizedBox(height: 20),

                      // Professionals list
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Available Professionals',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            '${filteredProfessionals.length} found',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // Show message if no results found
                      if (filteredProfessionals.isEmpty)
                        Expanded(
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.search_off,
                                  size: 64,
                                  color: Colors.grey[400],
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  controller.industryProfessionals.isEmpty
                                      ? 'No professionals available'
                                      : 'No professionals found',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.grey[600],
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  controller.industryProfessionals.isEmpty
                                      ? 'No industry professionals have registered yet'
                                      : 'Try adjusting your search terms',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey[500],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      else
                        Expanded(
                          child: ListView.builder(
                            itemCount: filteredProfessionals.length,
                            itemBuilder: (context, index) {
                              final professional = filteredProfessionals[index];
                              final isSelected =
                                  selectedProfessionalId == professional.id;

                              return Card(
                                margin: const EdgeInsets.only(bottom: 8),
                                color:
                                    isSelected ? Colors.blue[50] : Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  side: BorderSide(
                                    color:
                                        isSelected
                                            ? Colors.blue
                                            : Colors.grey[300]!,
                                    width: isSelected ? 2 : 1,
                                  ),
                                ),
                                child: ListTile(
                                  leading: CircleAvatar(
                                    radius: 25,
                                    backgroundImage:
                                        professional.profilePictureUrl !=
                                                    null &&
                                                professional
                                                    .profilePictureUrl!
                                                    .isNotEmpty
                                            ? NetworkImage(
                                              professional.profilePictureUrl!,
                                            )
                                            : null,
                                    backgroundColor: Colors.grey[200],
                                    child:
                                        professional.profilePictureUrl ==
                                                    null ||
                                                professional
                                                    .profilePictureUrl!
                                                    .isEmpty
                                            ? const Icon(Icons.person, size: 30)
                                            : null,
                                  ),
                                  title: Text(
                                    professional.fullName,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                    ),
                                  ),
                                  subtitle: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        professional.profession,
                                        style: TextStyle(
                                          color: Colors.grey[600],
                                          fontSize: 14,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.business,
                                            size: 16,
                                            color: Colors.grey[600],
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            '${professional.company} • ${professional.yearsOfExperience} years',
                                            style: TextStyle(
                                              color: Colors.grey[600],
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  trailing:
                                      isSelected
                                          ? const Icon(
                                            Icons.check_circle,
                                            color: Colors.blue,
                                            size: 24,
                                          )
                                          : null,
                                  onTap: () {
                                    setState(() {
                                      selectedProfessionalId = professional.id;
                                      selectedProfessionalName =
                                          professional.fullName;
                                    });
                                  },
                                ),
                              );
                            },
                          ),
                        ),

                      const SizedBox(height: 16),
                      SizedBox(height: 50),

                      // Submit button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed:
                              selectedProfessionalId != null
                                  ? () async {
                                    final success = await controller
                                        .assignProfessionalToRequest(
                                          requestId,
                                          selectedProfessionalId!,
                                        );
                                    Navigator.of(context).pop();
                                    if (success) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'Professional assigned successfully: $selectedProfessionalName',
                                          ),
                                          backgroundColor: Colors.green,
                                        ),
                                      );
                                    } else {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            'Failed to assign professional. Please try again.',
                                          ),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                    }
                                  }
                                  : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: ColorConstant.nookBlue,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'Assign Professional',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 50),
                    ],
                  ),
                );
              });
            },
          ),
    );
  }

  Widget _buildSupportRequestCard(AskForSupportModel request) {
    Color statusColor;
    String statusText;
    switch (request.adminApprovalStatus) {
      case 'approved':
        statusColor = Colors.green;
        statusText = 'Approved';
        break;
      case 'rejected':
        statusColor = Colors.red;
        statusText = 'Rejected';
        break;
      case 'pending':
        statusColor = Colors.orange;
        statusText = 'Pending';
        break;
      default:
        statusColor = Colors.grey;
        statusText = 'Unknown';
    }
    if (request.chatStatus == 'completed') {
      statusColor = Colors.purple;
      statusText = 'Completed';
    } else if (request.adminApprovalStatus == 'approved' &&
        request.chatStatus != 'completed') {
      statusColor = Colors.blue;
      statusText = 'Ongoing';
    }
    final date =
        "${request.createdAt.day.toString().padLeft(2, '0')} / ${request.createdAt.month.toString().padLeft(2, '0')} / ${request.createdAt.year}";
    final time =
        "${request.createdAt.hour.toString().padLeft(2, '0')}:${request.createdAt.minute.toString().padLeft(2, '0')}";
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundImage:
                      request.userimageURL.isNotEmpty
                          ? NetworkImage(request.userimageURL)
                          : null,
                  backgroundColor: Colors.grey[200],
                  child:
                      request.userimageURL.isEmpty
                          ? const Icon(
                            Icons.person,
                            color: Colors.grey,
                            size: 32,
                          )
                          : null,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        request.userName,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '$date  |  $time',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: statusColor),
                  ),
                  child: Text(
                    statusText,
                    style: TextStyle(
                      color: statusColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              request.typeOfProfessionalNeeded,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
            ),
            const SizedBox(height: 6),
            Text(
              request.postContent,
              style: const TextStyle(fontSize: 14, color: Colors.black87),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    request.typeOfProfessionalNeeded,
                    style: TextStyle(
                      color: statusColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (request.assinedProfessionalId != null &&
                request.assinedProfessionalId!.isNotEmpty)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 16,
                        backgroundImage:
                            (request.assinedProfessionalImageURL != null &&
                                    request
                                        .assinedProfessionalImageURL!
                                        .isNotEmpty)
                                ? NetworkImage(
                                  request.assinedProfessionalImageURL!,
                                )
                                : null,
                        backgroundColor: Colors.grey[300],
                        child:
                            (request.assinedProfessionalImageURL == null ||
                                    request
                                        .assinedProfessionalImageURL!
                                        .isEmpty)
                                ? const Icon(
                                  Icons.person,
                                  size: 16,
                                  color: Colors.grey,
                                )
                                : null,
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            request.assinedProfessionalName ?? '',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  if (request.professionalRejectionMessage != null &&
                      request.professionalRejectionMessage!.isNotEmpty)
                    Container(
                      margin: const EdgeInsets.only(top: 8),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.orange.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: Colors.orange.withOpacity(0.3),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.message,
                                size: 16,
                                color: Colors.orange[700],
                              ),
                              const SizedBox(width: 6),
                              Text(
                                'Professional Message:',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                  color: Colors.orange[700],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            request.professionalRejectionMessage!,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.orange[800],
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              )
            else if (request.adminApprovalStatus == 'approved')
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        _showAssignProfessionalBottomSheet(context, request.id);
                      },
                      icon: const Icon(Icons.person_add_alt_1),
                      label: const Text('Assign Professional'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ColorConstant.nookBlue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                ],
              )
            else
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        final success = await controller.approveSupportRequest(
                          request.id,
                        );
                        if (success) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Request approved successfully'),
                              backgroundColor: Colors.green,
                            ),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Failed to approve request. Please try again.',
                              ),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      },
                      icon: const Icon(Icons.check_circle),
                      label: const Text('Approve'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        _showRejectDialog(context);
                      },
                      icon: const Icon(Icons.cancel_outlined),
                      label: const Text('Reject with Message'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Professional support management')),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        final displayList = controller.filteredRequests;

        return Column(
          children: [
            _buildFilterTabs(),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Total Requests:  ${displayList.length}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.refresh),
                    onPressed: controller.refreshData,
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: displayList.length,
                itemBuilder: (context, index) {
                  final request = displayList[index];
                  return _buildSupportRequestCard(request);
                },
              ),
            ),
          ],
        );
      }),
    );
  }
}
