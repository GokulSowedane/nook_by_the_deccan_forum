import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/core/constants/style.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/community_activities/view/community_activities_main_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/meeting_activities/widgets/meeting_page_tile_widget.dart';

import '../../../administrator/admistrator home/view/administator_main_page.dart';
import '../../event_activities/widgets/event_page_tile_widget.dart';
import '../../workhop_activities/widgets/workshop_list_tile_widget.dart';
import '../controller/nook_community_home_page_controller.dart';
import '../widget/community_drawer.dart';

class NookCommunityHomePage extends StatelessWidget {
  NookCommunityHomePage({super.key});
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<NookCommunityHomePageController>(
      init: NookCommunityHomePageController(),
      builder: (controller) {
        return Scaffold(
          key: _scaffoldKey,
          drawer: communityDrawer(),
          appBar: AppBar(
            title: const Text("Community"),
            leading: IconButton(
              onPressed: () {
                _scaffoldKey.currentState?.openDrawer();
              },
              icon: Icon(Icons.menu),
            ),
            actions: [
              Obx(() {
                final nook = controller.nookDataController.nookModel.value;
                final currentUserUID =
                    controller.userProfileController.userProfile.value?.userUID;

                final bool isCreator =
                    (nook?.createdBy != null &&
                        nook?.createdBy == currentUserUID);
                final bool isManager =
                    nook?.manager.contains(currentUserUID) == true;
                final bool canSeeAdminButton = isCreator || isManager;

                if (!canSeeAdminButton) {
                  return SizedBox.shrink();
                }

                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton.icon(
                    icon: Icon(Icons.admin_panel_settings),
                    style: elevatedButtonstyle,
                    onPressed: () {
                      Get.to(() => AdministatorMainPage());
                    },
                    label: Text("Administrator"),
                  ),
                );
              }),
            ],
          ),
          body: Column(
            children: [
              const SizedBox(height: 16),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 5),
                padding: const EdgeInsets.all(4), // spacing around the tab bar
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                ),
                child: TabBar(
                  controller: controller.tabController,
                  indicator: BoxDecoration(
                    color: ColorConstant.nookBlue,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  labelColor: Colors.white,
                  unselectedLabelColor: Colors.black,
                  labelStyle: const TextStyle(fontWeight: FontWeight.bold),
                  indicatorSize: TabBarIndicatorSize.tab,
                  overlayColor: WidgetStateProperty.all(Colors.transparent),
                  dividerColor: Colors.transparent, // removes the bottom line
                  tabs: controller.tabs.map((tab) => Tab(text: tab)).toList(),
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: TabBarView(
                  controller: controller.tabController,
                  children: [
                    Obx(() {
                      if (controller.isLoadingEvents.value) {
                        return Center(child: CircularProgressIndicator());
                      } else if (controller.events.isEmpty) {
                        return Center(child: Text("No Events Found"));
                      } else {
                        return Obx(
                          () => EventPageTileWidget(
                            // ignore: invalid_use_of_protected_member
                            eventModel: controller.events.value,
                          ),
                        );
                      }
                    }),
                    Obx(() {
                      if (controller.isLoadingWorkshop.value) {
                        return Center(child: CircularProgressIndicator());
                      } else if (controller.events.isEmpty) {
                        return Center(child: Text("No Workshop Found"));
                      } else {
                        return Obx(
                          () => WorkshopPageTileWidget(
                            // ignore: invalid_use_of_protected_member
                            workshopModel: controller.workshops.value,
                          ),
                        );
                      }
                    }),
                    Obx(() {
                      if (controller.isLoadingMeeting.value) {
                        return Center(child: CircularProgressIndicator());
                      } else if (controller.meetings.isEmpty) {
                        return Center(child: Text("No meetings Found"));
                      } else {
                        return Obx(
                          () => MeetingPageTileWidget(
                            // ignore: invalid_use_of_protected_member
                            meetingModel: controller.meetings.value,
                          ),
                        );
                      }
                    }),
                    CommunityActivitiesMainPage(),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
