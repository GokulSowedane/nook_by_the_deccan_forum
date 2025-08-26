import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/get_support_from_admin/view/create_new_support_request_to_admin_page.dart';

import '../controller/get_support_from_admin_controller.dart';

class GetSupportFromAdminMainPage extends StatefulWidget {
  const GetSupportFromAdminMainPage({super.key});

  @override
  State<GetSupportFromAdminMainPage> createState() =>
      _GetSupportFromAdminMainPageState();
}

class _GetSupportFromAdminMainPageState
    extends State<GetSupportFromAdminMainPage> {
  late final GetSupportFromAdminController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(GetSupportFromAdminController());
    controller.fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: ColorConstant.nookBlue,
        foregroundColor: Colors.white,
        onPressed: () {
          Get.to(() => CreateNewSupportRequestToAdminPage());
        },
        label: const Text('Write support request'),
        icon: const Icon(Icons.add),
      ),
      appBar: AppBar(title: const Text('Support requests to admin')),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.supportRequests.isEmpty) {
          return const Center(child: Text('No support requests found.'));
        }
        return ListView.builder(
          itemCount: controller.supportRequests.length,
          itemBuilder: (context, index) {
            final request = controller.supportRequests[index];
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Card(
                  elevation: 6,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(
                      color: ColorConstant.nookBlue.withOpacity(0.3),
                      width: 2,
                    ),
                  ),
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 28,
                              backgroundImage: NetworkImage(request.userImage),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    request.userName,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.access_time,
                                        size: 16,
                                        color: Colors.grey,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        DateFormat(
                                          'yyyy-MM-dd HH:mm',
                                        ).format(request.createdAt),
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: ColorConstant.nookBlue.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                '#${request.ticketId}',
                                style: TextStyle(
                                  color: ColorConstant.nookBlue,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.message,
                              color: Colors.blueGrey,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                request.message,
                                style: const TextStyle(fontSize: 15),
                              ),
                            ),
                          ],
                        ),
                        if (request.attachments.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Icon(
                                Icons.attachment,
                                color: Colors.deepPurple,
                                size: 20,
                              ),
                              const SizedBox(width: 6),
                              Chip(
                                label: Text(
                                  '${request.attachments.length} Attachment${request.attachments.length > 1 ? 's' : ''}',
                                ),
                                backgroundColor: Colors.deepPurple.withOpacity(
                                  0.1,
                                ),
                                labelStyle: const TextStyle(
                                  color: Colors.deepPurple,
                                ),
                                avatar: const Icon(
                                  Icons.insert_drive_file,
                                  color: Colors.deepPurple,
                                  size: 18,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 0,
                  ),
                  child:
                      request.replayMessage.isNotEmpty
                          ? Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.reply,
                                color: Colors.green,
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Container(
                                  margin: const EdgeInsets.only(
                                    top: 8,
                                    bottom: 16,
                                  ),
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: Colors.green.withOpacity(0.08),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    'Admin Reply: ${request.replayMessage}',
                                    style: const TextStyle(
                                      color: Colors.green,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          )
                          : Container(
                            margin: const EdgeInsets.only(top: 8, bottom: 16),
                            padding: const EdgeInsets.symmetric(
                              vertical: 10,
                              horizontal: 12,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.grey.withOpacity(0.08),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: const [
                                Icon(
                                  Icons.hourglass_empty,
                                  color: Colors.grey,
                                  size: 18,
                                ),
                                SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    'Awaiting admin reply…',
                                    style: TextStyle(
                                      color: Colors.grey,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                ),
              ],
            );
          },
        );
      }),
    );
  }
}
