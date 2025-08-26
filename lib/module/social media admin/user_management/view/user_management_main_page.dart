import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/data/models/nook_user_model/nook_user_model.dart';
import 'package:nook_by_the_deccan_forum/module/social%20media%20admin/user_management/controller/user_management_controller.dart';
import 'package:nook_by_the_deccan_forum/module/social%20media%20admin/user_management/view/join_request_list_page.dart';
import 'package:nook_by_the_deccan_forum/module/social%20media%20admin/user_management/view/user_profile_view_page.dart';
import 'package:nook_by_the_deccan_forum/module/social%20media%20admin/user_management/view/widgets/search_filter_widget.dart';
import 'package:nook_by_the_deccan_forum/module/social%20media%20admin/user_management/view/widgets/user_tile_widget.dart';

class UserManagementMainPage extends StatefulWidget {
  final String nookID;
  const UserManagementMainPage({super.key, required this.nookID});

  @override
  State<UserManagementMainPage> createState() => _UserManagementMainPageState();
}

class _UserManagementMainPageState extends State<UserManagementMainPage> {
  late UserManagementController controller;

  @override
  void initState() {
    super.initState();
    // Initialize the controller
    Get.put(UserManagementController());
    controller = Get.find<UserManagementController>();

    // Fetch users when page loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.fetchUsers(widget.nookID);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Refresh pending requests count when dependencies change (e.g., returning from another page)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.refreshPendingRequestsCount(widget.nookID);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: const Text(
          "User management",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: ColorConstant.nookBlue,
        elevation: 0,
        actions: [
          // Refresh button
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: () {
              controller.fetchUsers(widget.nookID);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Header with stats and pending requests button
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: ColorConstant.nookBlue,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: Column(
              children: [
                // Stats row
                Obx(
                  () => Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Total Users",
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.8),
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                "${controller.totalUsers.value}",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: ColorConstant.nookBlue,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 12,
                              ),
                            ),
                            icon: const Icon(
                              Icons.watch_later_outlined,
                              size: 18,
                            ),
                            onPressed: () async {
                              await Get.to(
                                () => PendingRequestListPage(
                                  nookID: widget.nookID,
                                ),
                              );
                              // Refresh the pending requests count when returning from the page
                              controller.refreshPendingRequestsCount(
                                widget.nookID,
                              );
                            },
                            label: Obx(
                              () => Text(
                                "Pending Requests${controller.pendingRequestsCount.value > 0 ? ' (${controller.pendingRequestsCount.value})' : ''}",
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      // Additional stats
                      Wrap(
                        spacing: 16,
                        runSpacing: 12,
                        alignment: WrapAlignment.spaceAround,
                        children: [
                          _buildStatItem(
                            label: "Managers",
                            value: "${controller.totalManagers}",
                            color: Colors.orange,
                          ),
                          _buildStatItem(
                            label: "Admins",
                            value: "${controller.totalAdmins}",
                            color: Colors.red,
                          ),
                          _buildStatItem(
                            label: "Professionals",
                            value: "${controller.totalProfessionals}",
                            color: Colors.purple,
                          ),
                          _buildStatItem(
                            label: "Blocked",
                            value: "${controller.totalBlockedUsers}",
                            color: Colors.grey,
                          ),
                          _buildStatItem(
                            label: "Warned",
                            value: "${controller.totalWarnedUsers}",
                            color: Colors.amber,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Search and filter widget
          const SearchFilterWidget(),

          // Users list
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(
                          ColorConstant.nookBlue,
                        ),
                      ),
                      SizedBox(height: 16),
                      Text(
                        'Loading users...',
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    ],
                  ),
                );
              }

              if (controller.errorMessage.value.isNotEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline,
                        size: 64,
                        color: Colors.grey[400],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        controller.errorMessage.value,
                        style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () => controller.fetchUsers(widget.nookID),
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                );
              }

              final filteredUsers = controller.filteredUsers;

              if (filteredUsers.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.people_outline,
                        size: 64,
                        color: Colors.grey[400],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        controller.users.isEmpty
                            ? 'No users found in this nook'
                            : 'No users match your search criteria',
                        style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                        textAlign: TextAlign.center,
                      ),
                      if (controller.searchQuery.value.isNotEmpty ||
                          controller.selectedUserType.value != 'All')
                        Padding(
                          padding: const EdgeInsets.only(top: 16),
                          child: ElevatedButton(
                            onPressed: () {
                              controller.clearSearch();
                              controller.updateSelectedUserType('All');
                            },
                            child: const Text('Clear Filters'),
                          ),
                        ),
                    ],
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: filteredUsers.length,
                itemBuilder: (context, index) {
                  final user = filteredUsers[index];
                  return UserTileWidget(
                    user: user,
                    nookID: widget.nookID,
                    onViewProfile: () => _navigateToUserProfile(user),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  void _navigateToUserProfile(NookUserModel user) {
    Get.to(() => UserProfileViewPage(user: user, nookID: widget.nookID));
  }

  Widget _buildStatItem({
    required String label,
    required String value,
    required Color color,
  }) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 12),
        ),
      ],
    );
  }

  @override
  void dispose() {
    // Clean up the controller when the page is disposed
    Get.delete<UserManagementController>();
    super.dispose();
  }
}
