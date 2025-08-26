import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/module/social%20media%20admin/user_management/controller/user_management_controller.dart';

class SearchFilterWidget extends StatelessWidget {
  const SearchFilterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<UserManagementController>();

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
        children: [
          // Search bar
          TextField(
            onChanged: controller.updateSearchQuery,
            decoration: InputDecoration(
              hintText: 'Search users by name, email, or profession...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: Obx(
                () =>
                    controller.searchQuery.value.isNotEmpty
                        ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: controller.clearSearch,
                        )
                        : const SizedBox.shrink(),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: ColorConstant.nookBlue, width: 2),
              ),
              filled: true,
              fillColor: Colors.grey[50],
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
            ),
          ),

          const SizedBox(height: 12),

          // Filter chips
          Obx(
            () => SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildFilterChip(
                    label: 'All',
                    isSelected: controller.selectedUserType.value == 'All',
                    onTap: () => controller.updateSelectedUserType('All'),
                  ),
                  const SizedBox(width: 8),
                  _buildFilterChip(
                    label: 'User',
                    isSelected: controller.selectedUserType.value == 'User',
                    onTap: () => controller.updateSelectedUserType('User'),
                    color: Colors.green,
                  ),
                  const SizedBox(width: 8),
                  _buildFilterChip(
                    label: 'Admin',
                    isSelected: controller.selectedUserType.value == 'Admin',
                    onTap: () => controller.updateSelectedUserType('Admin'),
                    color: Colors.red,
                  ),
                  const SizedBox(width: 8),
                  _buildFilterChip(
                    label: 'Manager',
                    isSelected: controller.selectedUserType.value == 'Manager',
                    onTap: () => controller.updateSelectedUserType('Manager'),
                    color: Colors.orange,
                  ),
                  const SizedBox(width: 8),
                  _buildFilterChip(
                    label: 'Professional',
                    isSelected:
                        controller.selectedUserType.value == 'Professional',
                    onTap:
                        () => controller.updateSelectedUserType('Professional'),
                    color: Colors.purple,
                  ),
                  const SizedBox(width: 8),
                  _buildFilterChip(
                    label: 'Warned',
                    isSelected: controller.selectedUserType.value == 'Warned',
                    onTap: () => controller.updateSelectedUserType('Warned'),
                    color: Colors.amber,
                  ),
                  const SizedBox(width: 8),
                  _buildFilterChip(
                    label: 'Blocked',
                    isSelected: controller.selectedUserType.value == 'Blocked',
                    onTap: () => controller.updateSelectedUserType('Blocked'),
                    color: Colors.grey,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
    Color? color,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color:
              isSelected
                  ? (color ?? ColorConstant.nookBlue).withOpacity(0.2)
                  : Colors.grey[100],
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color:
                isSelected
                    ? (color ?? ColorConstant.nookBlue)
                    : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color:
                isSelected
                    ? (color ?? ColorConstant.nookBlue)
                    : Colors.grey[700],
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}
