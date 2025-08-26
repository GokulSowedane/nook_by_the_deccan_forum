import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/data/models/ask_for_help/ask_for_support_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/ask_for_support/controller/ask_for_professional_support_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/ask_for_support/view/create_new_support_request_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/ask_for_support/view/user_support_request_preview_page.dart';

class UserSupportRequestsListingPage extends StatefulWidget {
  const UserSupportRequestsListingPage({super.key});

  @override
  State<UserSupportRequestsListingPage> createState() =>
      _UserSupportRequestsListingPageState();
}

class _UserSupportRequestsListingPageState
    extends State<UserSupportRequestsListingPage> {
  final AskForProfessionalSupportController controller = Get.put(
    AskForProfessionalSupportController(),
  );
  final RxString selectedFilter = 'all'.obs;

  @override
  void initState() {
    super.initState();
    // Fetch all support requests for the community
    _fetchAllSupportRequests();
  }

  Future<void> _fetchAllSupportRequests() async {
    await controller.fetchAllSupportRequests();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Community Support Requests'),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        titleTextStyle: const TextStyle(
          color: Colors.black87,
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => _fetchAllSupportRequests(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: ColorConstant.nookBlue,
        foregroundColor: Colors.white,
        onPressed: () {
          Get.to(() => const CreateNewSupportRequestPage());
        },
        label: const Text('Create Support Request'),
        icon: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          _buildFilterTabs(),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              final requests = _getFilteredRequests();

              if (requests.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.support_agent,
                        size: 64,
                        color: Colors.grey[400],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'No support requests found',
                        style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: requests.length,
                itemBuilder: (context, index) {
                  final request = requests[index];
                  return _buildSupportRequestCard(request);
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterTabs() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          _buildFilterChip('All', 'all'),
          const SizedBox(width: 8),
          _buildFilterChip('Pending', 'pending'),
          const SizedBox(width: 8),
          _buildFilterChip('Completed', 'completed'),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, String value) {
    return Obx(
      () => FilterChip(
        label: Text(label),
        selected: selectedFilter.value == value,
        onSelected: (selected) {
          if (selected) {
            selectedFilter.value = value;
          }
        },
        selectedColor: ColorConstant.nookBlue.withOpacity(0.2),
        checkmarkColor: ColorConstant.nookBlue,
      ),
    );
  }

  List<AskForSupportModel> _getFilteredRequests() {
    final allRequests = controller.allSupportRequests;

    switch (selectedFilter.value) {
      case 'pending':
        return allRequests
            .where((request) => request.adminApprovalStatus == 'pending')
            .toList();
      case 'completed':
        return allRequests
            .where((request) => request.chatStatus == 'completed')
            .toList();
      default:
        return allRequests;
    }
  }

  Widget _buildSupportRequestCard(AskForSupportModel request) {
    final date = DateFormat('dd MMM yyyy').format(request.createdAt);
    final time = DateFormat('hh:mm a').format(request.createdAt);

    Color statusColor;
    String statusText;

    switch (request.adminApprovalStatus) {
      case 'pending':
        statusColor = Colors.orange;
        statusText = 'Pending';
        break;
      case 'approved':
        statusColor = Colors.green;
        statusText = 'Approved';
        break;
      case 'rejected':
        statusColor = Colors.red;
        statusText = 'Rejected';
        break;
      default:
        statusColor = Colors.grey;
        statusText = 'Unknown';
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          Get.to(() => UserSupportRequestPreviewPage(supportRequest: request));
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundImage:
                        request.userimageURL.isNotEmpty
                            ? NetworkImage(request.userimageURL)
                            : null,
                    backgroundColor: Colors.grey[200],
                    child:
                        request.userimageURL.isEmpty
                            ? const Icon(Icons.person, color: Colors.grey)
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
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          request.userEmail,
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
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
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                'Support Type: ${request.typeOfSuppport}',
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Professional Needed: ${request.typeOfProfessionalNeeded}',
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                request.postContent,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: Colors.grey[700], fontSize: 13),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '$date at $time',
                    style: TextStyle(color: Colors.grey[500], fontSize: 12),
                  ),
                  if (request.assinedProfessionalId != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'Professional Assigned',
                        style: TextStyle(
                          color: Colors.blue[700],
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
