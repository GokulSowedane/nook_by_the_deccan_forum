import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/meeting_management/controller/admin_meetings_management_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/meeting_management/controller/create_meetings_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/meeting_management/widgets/meetings_gallery_grid_view.dart';

import '../../../../../core/constants/colors.dart';
import '../../../../../core/constants/style.dart';

class CreateMeetingsFinalPage extends StatelessWidget {
  const CreateMeetingsFinalPage({super.key});

  @override
  Widget build(BuildContext context) {
    final CreateMeetingsController controller =
        Get.find<CreateMeetingsController>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create meeting - Additional images'),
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
                  const MeetingsGalleryGridView(),
                  const SizedBox(height: 100),

                  // Event Name
                  ElevatedButton.icon(
                    style: elevatedButtonstyle,
                    icon: const Icon(Icons.add),
                    onPressed: () async {
                      await controller.createMeeting(context);
                      Get.find<AdminMeetingsManagementController>()
                          .loadMeeting();
                    },
                    label: const Text("Create new meeting"),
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
