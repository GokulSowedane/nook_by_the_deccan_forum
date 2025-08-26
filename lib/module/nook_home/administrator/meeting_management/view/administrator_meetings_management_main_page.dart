import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/constants/style.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/meeting_management/bindings/create_meeting_binding.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/meeting_management/controller/admin_meetings_management_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/meeting_management/view/admin_meetings_page_tile_widget.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/meeting_management/view/create_meetings_name_form_page.dart';

class AdministratorMeetingsManagementMainPage extends StatefulWidget {
  const AdministratorMeetingsManagementMainPage({super.key});

  @override
  State<AdministratorMeetingsManagementMainPage> createState() =>
      _AdministratorMeetingsManagementMainPageState();
}

class _AdministratorMeetingsManagementMainPageState
    extends State<AdministratorMeetingsManagementMainPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Meetings Management"),
        surfaceTintColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("All meetings(10)"),
                ElevatedButton.icon(
                  icon: Icon(Icons.add),
                  style: elevatedButtonstyle,
                  onPressed: () {
                    Get.to(
                      () => CreateMeetingsNameFormPage(),
                      binding: CreateMeetingBinding(),
                    );
                  },
                  label: Text("Create new meeting"),
                ),
              ],
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: GetBuilder<AdminMeetingsManagementController>(
                builder: (controller) {
                  if (controller.isLoadingMeeting.value) {
                    return Center(child: CircularProgressIndicator());
                  }
                  if (controller.meetings.isEmpty) {
                    return Center(child: Text("No meetings found"));
                  }
                  return AdminMeetingsPageTileWidget(
                    meetings: controller.meetings,
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
