import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/data/models/community_post_model/post_report_model.dart';
import 'package:nook_by_the_deccan_forum/module/social%20media%20admin/post_management/controller/post_reports_controller.dart';
import 'package:nook_by_the_deccan_forum/module/social%20media%20admin/post_management/view/post_report_detail_page.dart';

class PostReportsListPage extends StatelessWidget {
  final String nookID;

  const PostReportsListPage({super.key, required this.nookID});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PostReportsController());

    // Fetch reports when page loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.fetchReports(nookID: nookID);
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Post reports'),

        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () async {
              await controller.fetchReports(nookID: nookID);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          _buildStatusFilter(controller),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(
                      ColorConstant.nookBlue,
                    ),
                  ),
                );
              }

              if (controller.filteredReports.isEmpty) {
                return const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.report_problem_outlined,
                        size: 64,
                        color: Colors.grey,
                      ),
                      SizedBox(height: 16),
                      Text(
                        'No reports found',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: controller.filteredReports.length,
                itemBuilder: (context, index) {
                  final report = controller.filteredReports[index];
                  return _buildReportCard(context, report, controller);
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusFilter(PostReportsController controller) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Filter by Status',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Obx(
            () => Wrap(
              spacing: 8,
              children: [
                _buildFilterChip(controller, 'all', 'All'),
                _buildFilterChip(controller, 'pending', 'Pending'),
                _buildFilterChip(controller, 'resolved', 'Resolved'),
                _buildFilterChip(controller, 'dismissed', 'Dismissed'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(
    PostReportsController controller,
    String status,
    String label,
  ) {
    final isSelected = controller.selectedStatus.value == status;
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        controller.setStatusFilter(status);
      },
      backgroundColor: Colors.grey[200],
      selectedColor: ColorConstant.nookBlue.withOpacity(0.2),
      checkmarkColor: ColorConstant.nookBlue,
      labelStyle: TextStyle(
        color: isSelected ? ColorConstant.nookBlue : Colors.black87,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
    );
  }

  Widget _buildReportCard(
    BuildContext context,
    PostReportModel report,
    PostReportsController controller,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          Get.to(
            () => PostReportDetailPage(
              report: report,
              nookID: nookID,
              controller: controller,
            ),
          );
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
                    backgroundColor: Colors.grey[300],
                    backgroundImage:
                        report.reporterImage.isNotEmpty
                            ? NetworkImage(report.reporterImage)
                            : null,
                    child:
                        report.reporterImage.isEmpty
                            ? Text(
                              report.reporterName.isNotEmpty
                                  ? report.reporterName[0].toUpperCase()
                                  : '?',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            )
                            : null,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          report.reporterName,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          'Reported ${DateFormat('MMM dd, yyyy').format(report.reportedAt)}',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _buildStatusChip(controller.getStatusText(report.status)),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                'Post by: ${report.postAuthorName}',
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Reason: ${report.reason}',
                style: TextStyle(color: Colors.grey[700], fontSize: 14),
              ),
              const SizedBox(height: 8),
              Text(
                report.postContent.length > 100
                    ? '${report.postContent.substring(0, 100)}...'
                    : report.postContent,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 13,
                  fontStyle: FontStyle.italic,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Tap to view details',
                    style: TextStyle(
                      color: ColorConstant.nookBlue,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: ColorConstant.nookBlue,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusChip(String status) {
    Color chipColor;
    switch (status.toLowerCase()) {
      case 'pending':
        chipColor = Colors.orange;
        break;
      case 'resolved':
        chipColor = Colors.green;
        break;
      case 'dismissed':
        chipColor = Colors.grey;
        break;
      default:
        chipColor = Colors.black;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: chipColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: chipColor.withOpacity(0.3)),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: chipColor,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
