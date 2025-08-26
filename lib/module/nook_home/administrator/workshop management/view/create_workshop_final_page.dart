import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/workshop%20management/controller/admin_workshop_management_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/workshop%20management/controller/create_workshop_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/workshop%20management/widget/workshop_gallary_grid_view.dart';

import '../../../../../core/constants/colors.dart';
import '../../../../../core/constants/style.dart';

class CreateWorkshopFinalPage extends StatelessWidget {
  const CreateWorkshopFinalPage({super.key});

  @override
  Widget build(BuildContext context) {
    final CreateWorkshopController controller =
        Get.find<CreateWorkshopController>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create workshop - Additional images'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Progress indicator
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 16.0,
              horizontal: 16.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Step 4 of 4: Additional images',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  borderRadius: BorderRadius.circular(10),
                  value: 4 / 4,
                  minHeight: 8,
                  backgroundColor: Colors.grey[300],
                  valueColor: AlwaysStoppedAnimation<Color>(
                    ColorConstant.nookBlue,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Image picker and display
                  const WorkshopGalleryGridView(),
                  const SizedBox(height: 100),

                  // Event Name
                  ElevatedButton.icon(
                    style: elevatedButtonstyle,
                    icon: const Icon(Icons.add),
                    onPressed: () async {
                      await controller.createWorkshop(context);
                      Get.find<AdminWorkshopManagementController>()
                          .loadWorkshop();
                    },
                    label: const Text("Create new workshop"),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
