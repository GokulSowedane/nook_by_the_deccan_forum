import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/constants/style.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/workshop%20management/bindings/create_workshop_binding.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/workshop%20management/controller/admin_workshop_management_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/workshop%20management/view/admin_workshop_page_tile_widget.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/workshop%20management/view/create_new_workshop_name_form_page.dart';

class AdministratorWorkshopManagementMainPage extends StatefulWidget {
  const AdministratorWorkshopManagementMainPage({super.key});

  @override
  State<AdministratorWorkshopManagementMainPage> createState() =>
      _AdministratorWorkshopManagementMainPageState();
}

class _AdministratorWorkshopManagementMainPageState
    extends State<AdministratorWorkshopManagementMainPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Workshop Management"),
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
                Text("All workshop(10)"),
                ElevatedButton.icon(
                  icon: Icon(Icons.add),
                  style: elevatedButtonstyle,
                  onPressed: () {
                    Get.to(
                      () => CreateNewWorkshopNameFormPage(),
                      binding: CreateWorkshopBinding(),
                    );
                  },
                  label: Text("Create new workshop"),
                ),
              ],
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: GetBuilder<AdminWorkshopManagementController>(
                builder: (controller) {
                  if (controller.isLoadingWorkshop.value) {
                    return Center(child: CircularProgressIndicator());
                  }
                  return AdminWorkshopPageTileWidget(
                    workshopModel: controller.workshops,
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
