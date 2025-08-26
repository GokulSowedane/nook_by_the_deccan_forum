import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/constants/style.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/event_management/bindings/create_event_page_binding.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/event_management/controller/admin_event_management_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/event_management/view/admin_event_page_tile_widget.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/event_management/view/create_new_event_name_form_page.dart';

class AdministratorEventManagementMainPage extends StatefulWidget {
  const AdministratorEventManagementMainPage({super.key});

  @override
  State<AdministratorEventManagementMainPage> createState() =>
      _AdministratorEventManagementMainPageState();
}

class _AdministratorEventManagementMainPageState
    extends State<AdministratorEventManagementMainPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Event Management"),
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
                Text("All events(10)"),
                ElevatedButton.icon(
                  icon: Icon(Icons.add),
                  style: elevatedButtonstyle,
                  onPressed: () {
                    Get.to(
                      () => CreateNewEventNameFormPage(),
                      binding: CreateEventPageBinding(),
                    );
                  },
                  label: Text("Create new event"),
                ),
              ],
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: GetBuilder<AdminEventManagementController>(
                builder: (controller) {
                  if (controller.isLoadingEvents.value) {
                    return Center(child: CircularProgressIndicator());
                  }
                  return AdminEventPageTileWidget(
                    eventModel: controller.events,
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
