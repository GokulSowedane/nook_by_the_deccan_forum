import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/ask_for_help/ask_for_support_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/industry_professionals/controller/professional_dash_board_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/industry_professionals/view/industy_professional_chat_page.dart';

class ProfeesionalsDashBoardPage extends StatelessWidget {
  const ProfeesionalsDashBoardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfessionalDashBoardController>(
      init: ProfessionalDashBoardController(),
      builder: (controller) {
        return DefaultTabController(
          length: 3,
          child: Scaffold(
            appBar: AppBar(
              title: const Text('Professional Dashboard'),
              bottom: const TabBar(
                tabs: [
                  Tab(text: 'Assigned Task'),
                  Tab(text: 'Ongoing Chat'),
                  Tab(text: 'Completed Task'),
                ],
              ),
            ),
            body: TabBarView(
              children: [
                // Assigned Task Tab
                Obx(() {
                  return RefreshIndicator(
                    onRefresh: controller.fetchAssignedTasks,
                    child:
                        controller.isLoadingAssigned.value
                            ? const Center(child: CircularProgressIndicator())
                            : controller.assignedTasks.isEmpty
                            ? const Center(child: Text('No assigned tasks'))
                            : ListView.builder(
                              itemCount: controller.assignedTasks.length,
                              itemBuilder: (context, index) {
                                final AskForSupportModel task =
                                    controller.assignedTasks[index];
                                return Card(
                                  elevation: 4,
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 10,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(18),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(16),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            CircleAvatar(
                                              radius: 28,
                                              backgroundImage:
                                                  task.userimageURL.isNotEmpty
                                                      ? NetworkImage(
                                                        task.userimageURL,
                                                      )
                                                      : null,
                                              child:
                                                  task.userimageURL.isEmpty
                                                      ? const Icon(
                                                        Icons.person,
                                                        size: 32,
                                                      )
                                                      : null,
                                            ),
                                            const SizedBox(width: 16),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child: Text(
                                                          task.userName,
                                                          style:
                                                              const TextStyle(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                fontSize: 18,
                                                              ),
                                                        ),
                                                      ),
                                                      Container(
                                                        padding:
                                                            const EdgeInsets.symmetric(
                                                              horizontal: 10,
                                                              vertical: 4,
                                                            ),
                                                        decoration: BoxDecoration(
                                                          color:
                                                              Colors
                                                                  .blue
                                                                  .shade50,
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                12,
                                                              ),
                                                        ),
                                                        child: const Text(
                                                          'Assigned',
                                                          style: TextStyle(
                                                            color: Colors.blue,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  const SizedBox(height: 4),
                                                  Text(
                                                    task.typeOfSuppport,
                                                    style: const TextStyle(
                                                      color: Colors.deepPurple,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 2),
                                                  Text(
                                                    'Requested: ${task.createdAt.toLocal().toString().split(' ')[0]}',
                                                    style: const TextStyle(
                                                      color: Colors.grey,
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 14),
                                        Text(
                                          task.postContent,
                                          style: const TextStyle(
                                            fontSize: 16,
                                            color: Colors.black87,
                                          ),
                                        ),
                                        const SizedBox(height: 16),
                                        (task.assinedProfessionalStatus ==
                                                'assigned')
                                            ? Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.end,
                                              children: [
                                                ElevatedButton(
                                                  style: ElevatedButton.styleFrom(
                                                    backgroundColor:
                                                        Colors.green,
                                                    foregroundColor:
                                                        Colors.white,
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            8,
                                                          ),
                                                    ),
                                                  ),
                                                  onPressed: () {
                                                    controller.acceptTask(
                                                      task.id,
                                                    );
                                                  },
                                                  child: const Text('Accept'),
                                                ),
                                                const SizedBox(width: 12),
                                                ElevatedButton(
                                                  style: ElevatedButton.styleFrom(
                                                    backgroundColor: Colors.red,
                                                    foregroundColor:
                                                        Colors.white,
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            8,
                                                          ),
                                                    ),
                                                  ),
                                                  onPressed: () {
                                                    controller.rejectTask(
                                                      task.id,
                                                    );
                                                  },
                                                  child: const Text('Reject'),
                                                ),
                                              ],
                                            )
                                            : const SizedBox.shrink(),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                  );
                }),
                // Ongoing Chat Tab
                Obx(() {
                  return RefreshIndicator(
                    onRefresh: controller.fetchOngoingChats,
                    child:
                        controller.isLoadingOngoing.value
                            ? const Center(child: CircularProgressIndicator())
                            : controller.ongoingChats.isEmpty
                            ? const Center(child: Text('No ongoing chats'))
                            : ListView.builder(
                              itemCount: controller.ongoingChats.length,
                              itemBuilder: (context, index) {
                                final AskForSupportModel chat =
                                    controller.ongoingChats[index];
                                return Card(
                                  elevation: 4,
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 10,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(18),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(16),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            CircleAvatar(
                                              radius: 28,
                                              backgroundImage:
                                                  chat.userimageURL.isNotEmpty
                                                      ? NetworkImage(
                                                        chat.userimageURL,
                                                      )
                                                      : null,
                                              child:
                                                  chat.userimageURL.isEmpty
                                                      ? const Icon(
                                                        Icons.person,
                                                        size: 32,
                                                      )
                                                      : null,
                                            ),
                                            const SizedBox(width: 16),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    chat.userName,
                                                    style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 18,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 4),
                                                  Text(
                                                    chat.typeOfSuppport,
                                                    style: const TextStyle(
                                                      color: Colors.deepPurple,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 2),
                                                  Text(
                                                    'Started: ${chat.createdAt.toLocal().toString().split(' ')[0]}',
                                                    style: const TextStyle(
                                                      color: Colors.grey,
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 14),
                                        Text(
                                          chat.postContent,
                                          style: const TextStyle(
                                            fontSize: 16,
                                            color: Colors.black87,
                                          ),
                                        ),
                                        const SizedBox(height: 16),
                                        Center(
                                          child: ElevatedButton.icon(
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: Colors.blue,
                                              foregroundColor: Colors.white,
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 32,
                                                    vertical: 12,
                                                  ),
                                            ),
                                            onPressed: () {
                                              final user =
                                                  controller
                                                      .userProfileController
                                                      .userProfile
                                                      .value!;
                                              log(
                                                controller
                                                    .ongoingChats[index]
                                                    .id
                                                    .toString(),
                                              );
                                              Get.to(
                                                () => IndustyProfessionalChatPage(
                                                  isProfessional: true,
                                                  supportRequestId:
                                                      controller
                                                          .ongoingChats[index]
                                                          .id,
                                                  nookId:
                                                      controller
                                                          .nookDataController
                                                          .nookModel
                                                          .value!
                                                          .docID,
                                                  userId:
                                                      controller
                                                          .userProfileController
                                                          .userProfile
                                                          .value!
                                                          .userUID!,
                                                  userName:
                                                      "${user.firstName!} ${user.lastName!}",
                                                ),
                                              );
                                            },
                                            icon: const Icon(
                                              Icons.chat_bubble_outline,
                                            ),
                                            label: const Text('Open Chat'),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                  );
                }),
                // Completed Task Tab
                Obx(() {
                  return RefreshIndicator(
                    onRefresh: controller.fetchCompletedTasks,
                    child:
                        controller.isLoadingCompleted.value
                            ? const Center(child: CircularProgressIndicator())
                            : controller.completedTasks.isEmpty
                            ? const Center(child: Text('No completed tasks'))
                            : ListView.builder(
                              itemCount: controller.completedTasks.length,
                              itemBuilder: (context, index) {
                                final AskForSupportModel task =
                                    controller.completedTasks[index];
                                return ListTile(
                                  title: Text(task.postContent),
                                  subtitle: Text(
                                    'Type: ${task.typeOfSuppport}',
                                  ),
                                );
                              },
                            ),
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }
}
