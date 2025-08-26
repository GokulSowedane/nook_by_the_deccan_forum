import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/core/widgets/network_cache_image_widget.dart';
import 'package:nook_by_the_deccan_forum/data/models/chat/chat_message_model.dart';
import 'package:nook_by_the_deccan_forum/data/models/user/user_model.dart';
import 'package:nook_by_the_deccan_forum/module/chat/controller/chat_message_controller.dart';
import 'package:nook_by_the_deccan_forum/module/chat/view/chat_box_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/ask_for_support/controller/ask_for_professional_support_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/ask_for_support/view/create_new_support_request_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/industry_professionals/view/industy_professional_chat_page.dart';
import 'package:nook_by_the_deccan_forum/module/user/controller/user_profile_controller.dart';

class AskForSupportMainPage extends StatefulWidget {
  const AskForSupportMainPage({super.key});

  @override
  State<AskForSupportMainPage> createState() => _AskForSupportMainPageState();
}

class _AskForSupportMainPageState extends State<AskForSupportMainPage> {
  final AskForProfessionalSupportController controller = Get.put(
    AskForProfessionalSupportController(),
  );

  Color _getButtonColor(dynamic support) {
    final userProfileController = Get.find<UserProfileController>();
    final currentUser = userProfileController.userProfile.value;
    if (currentUser?.userUID == null) {
      return support.chatStatus == 'completed'
          ? Colors.grey[400]!
          : ColorConstant.nookBlue;
    }

    final existingChat = _getExistingChat(support, currentUser!);

    if (support.chatStatus == 'completed') {
      return Colors.grey[400]!;
    } else if (support.chatStatus == 'open') {
      return existingChat != null ? Colors.green[600]! : ColorConstant.nookBlue;
    } else {
      return existingChat != null ? Colors.green[600]! : ColorConstant.nookBlue;
    }
  }

  Icon _getButtonIcon(dynamic support) {
    final userProfileController = Get.find<UserProfileController>();
    final currentUser = userProfileController.userProfile.value;
    if (currentUser?.userUID == null) {
      return const Icon(Icons.chat_bubble_outline, size: 20);
    }

    final existingChat = _getExistingChat(support, currentUser!);

    if (support.chatStatus == 'completed') {
      return const Icon(Icons.check_circle, size: 20);
    } else if (support.chatStatus == 'open') {
      return Icon(
        existingChat != null ? Icons.chat_bubble : Icons.chat_bubble_outline,
        size: 20,
      );
    } else {
      return Icon(
        existingChat != null ? Icons.chat_bubble : Icons.chat_bubble_outline,
        size: 20,
      );
    }
  }

  Text _getButtonLabel(dynamic support) {
    final userProfileController = Get.find<UserProfileController>();
    final currentUser = userProfileController.userProfile.value;
    if (currentUser?.userUID == null) {
      return Text(
        'Chat with ${support.assinedProfessionalName ?? support.assinedProfessionalemail ?? 'Professional'}',
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      );
    }

    final existingChat = _getExistingChat(support, currentUser!);

    if (support.chatStatus == 'completed') {
      return const Text(
        'Chat Completed',
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      );
    } else if (support.chatStatus == 'open') {
      return Text(
        existingChat != null
            ? 'Continue Chat with ${support.assinedProfessionalName ?? support.assinedProfessionalemail ?? 'Professional'}'
            : 'Active Chat - Tap to Continue',
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      );
    } else {
      return Text(
        existingChat != null
            ? 'Continue Chat with ${support.assinedProfessionalName ?? support.assinedProfessionalemail ?? 'Professional'}'
            : 'Chat with ${support.assinedProfessionalName ?? support.assinedProfessionalemail ?? 'Professional'}',
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      );
    }
  }

  ChatMessageModel? _getExistingChat(
    dynamic support,
    UserProfileModel currentUser,
  ) {
    final chatController = Get.find<ChatMessageController>();
    final List<String> userIds = [
      currentUser.userUID!,
      support.assinedProfessionalId!,
    ];
    userIds.sort();
    final chatRoomId = userIds.join('_');
    return chatController.chatList.firstWhereOrNull(
      (chat) => chat.id == chatRoomId,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      }
      if (controller.supportRequests.isEmpty) {
        return Scaffold(
          appBar: AppBar(title: const Text('Ask for professional support')),
          floatingActionButton: FloatingActionButton.extended(
            backgroundColor: ColorConstant.nookBlue,
            foregroundColor: Colors.white,
            onPressed: () {
              Get.to(() => CreateNewSupportRequestPage());
            },
            label: const Text('Ask support from professionals'),
            icon: const Icon(Icons.add),
          ),
          body: Center(child: Text('No support requests found yet. ')),
        );
      }
      return Scaffold(
        floatingActionButton: FloatingActionButton.extended(
          backgroundColor: ColorConstant.nookBlue,
          foregroundColor: Colors.white,
          onPressed: () {
            Get.to(() => CreateNewSupportRequestPage());
          },
          label: const Text('Ask support from professionals'),
          icon: const Icon(Icons.add),
        ),
        appBar: AppBar(title: const Text('Ask for professional support')),
        body: ListView.builder(
          itemCount: controller.supportRequests.length,
          itemBuilder: (context, index) {
            final support = controller.supportRequests[index];
            final date = DateFormat('dd MMM yyyy').format(support.createdAt);
            final time = DateFormat('hh:mm a').format(support.createdAt);
            return Column(
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.15),
                        blurRadius: 10,
                        spreadRadius: 2,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            NetworkCacheImageWidget(
                              networkImageUrl: support.userimageURL,
                              height: 54,
                              width: 54,
                              radius: 27,
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    support.userName,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 17,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    support.userEmail,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  Text(
                                    support.userMobile,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  date,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: Colors.grey,
                                  ),
                                ),
                                Text(
                                  time,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          support.postContent,
                          style: const TextStyle(fontSize: 15),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Chip(
                              label: Text('Type: ${support.typeOfSuppport}'),
                              backgroundColor: ColorConstant.frenchSkyBlue
                                  .withOpacity(0.2),
                              labelStyle: const TextStyle(
                                color: ColorConstant.nookBlue,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Chip(
                              label: Text(
                                'Professional: ${support.typeOfProfessionalNeeded}',
                              ),
                              backgroundColor: ColorConstant.lightSilver2
                                  .withOpacity(0.3),
                              labelStyle: const TextStyle(
                                color: ColorConstant.nookBlue,
                              ),
                            ),
                          ],
                        ),
                        if (support.assinedProfessionalId != null &&
                            support.assinedProfessionalId!.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 10.0),
                            child: Row(
                              children: [
                                if (support.assinedProfessionalImageURL !=
                                        null &&
                                    support
                                        .assinedProfessionalImageURL!
                                        .isNotEmpty)
                                  NetworkCacheImageWidget(
                                    networkImageUrl:
                                        support.assinedProfessionalImageURL!,
                                    height: 36,
                                    width: 36,
                                    radius: 18,
                                  ),
                                const SizedBox(width: 8),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      support.assinedProfessionalemail ?? '',
                                      style: const TextStyle(
                                        fontSize: 13,
                                        color: Colors.black87,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      support.assinedProfessionalphone ?? '',
                                      style: const TextStyle(
                                        fontSize: 13,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        // Add chat button when professional has accepted
                        if (support.adminApprovalStatus == 'approved' &&
                            support.assinedProfessionalStatus == 'approved' &&
                            support.assinedProfessionalId != null &&
                            support.assinedProfessionalId!.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 12.0),
                            child: SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                onPressed:
                                    support.chatStatus == 'completed'
                                        ? null // Disable button if chat is completed
                                        : () async {
                                          // Navigate to the professional chat page
                                          try {
                                            // Get current user profile
                                            final userProfileController =
                                                Get.find<
                                                  UserProfileController
                                                >();
                                            final currentUser =
                                                userProfileController
                                                    .userProfile
                                                    .value;

                                            if (currentUser == null ||
                                                currentUser.userUID == null) {
                                              Get.snackbar(
                                                'Error',
                                                'User profile not available',
                                                snackPosition:
                                                    SnackPosition.BOTTOM,
                                              );
                                              return;
                                            }

                                            // Get the chat controller to check for existing chats
                                            final chatController =
                                                Get.find<
                                                  ChatMessageController
                                                >();

                                            // Generate the chat room ID (same logic as the chat system)
                                            final List<String> userIds = [
                                              currentUser.userUID!,
                                              support.assinedProfessionalId!,
                                            ];
                                            userIds.sort();
                                            final chatRoomId = userIds.join(
                                              '_',
                                            );

                                            // Check if a chat already exists between user and professional
                                            final existingChat = chatController
                                                .chatList
                                                .firstWhereOrNull(
                                                  (chat) =>
                                                      chat.id == chatRoomId,
                                                );

                                            if (existingChat != null) {
                                              // Chat exists - open the existing chat
                                              Get.to(
                                                () => ChatBoxPage(
                                                  chat: existingChat,
                                                ),
                                              );
                                            } else {
                                              // No existing chat - create new one and then open professional chat page
                                              // First, get the professional's user profile
                                              final professionalUser =
                                                  await userProfileController
                                                      .loadSelectedUserProfile(
                                                        uid:
                                                            support
                                                                .assinedProfessionalId!,
                                                      );

                                              if (professionalUser == null) {
                                                Get.snackbar(
                                                  'Error',
                                                  'Professional profile not available',
                                                  snackPosition:
                                                      SnackPosition.BOTTOM,
                                                );
                                                return;
                                              }

                                              // Create the chat room
                                              final newChat = await chatController
                                                  .createChatRoomWithUser(
                                                    professionalUser,
                                                    controller
                                                            .nookDataController
                                                            .nookModel
                                                            .value
                                                            ?.docID ??
                                                        'support_requests',
                                                    'Professional Support',
                                                  );

                                              // Now navigate to the professional chat page
                                              Get.to(
                                                () => IndustyProfessionalChatPage(
                                                  isProfessional:
                                                      false, // User side
                                                  supportRequestId: support.id,
                                                  nookId:
                                                      controller
                                                          .nookDataController
                                                          .nookModel
                                                          .value
                                                          ?.docID ??
                                                      'support_requests',
                                                  userId: currentUser.userUID!,
                                                  userName:
                                                      '${currentUser.firstName ?? ''} ${currentUser.lastName ?? ''}'
                                                              .trim()
                                                              .isEmpty
                                                          ? 'User'
                                                          : '${currentUser.firstName ?? ''} ${currentUser.lastName ?? ''}'
                                                              .trim(),
                                                  userAvatarUrl:
                                                      currentUser.userImageURL,
                                                ),
                                              );
                                            }
                                          } catch (e) {
                                            Get.snackbar(
                                              'Error',
                                              'Failed to open chat: ${e.toString()}',
                                              snackPosition:
                                                  SnackPosition.BOTTOM,
                                            );
                                          }
                                        },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: _getButtonColor(support),
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 12,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                icon: _getButtonIcon(support),
                                label: _getButtonLabel(support),
                              ),
                            ),
                          ),
                        // Show existing chat indicator when available
                        if (support.adminApprovalStatus == 'approved' &&
                            support.assinedProfessionalStatus == 'approved' &&
                            support.assinedProfessionalId != null &&
                            support.assinedProfessionalId!.isNotEmpty)
                          Builder(
                            builder: (context) {
                              // Check if there's an existing chat
                              final userProfileController =
                                  Get.find<UserProfileController>();
                              final currentUser =
                                  userProfileController.userProfile.value;
                              if (currentUser?.userUID == null)
                                return const SizedBox.shrink();

                              final existingChat = _getExistingChat(
                                support,
                                currentUser!,
                              );

                              if (existingChat != null) {
                                return Padding(
                                  padding: const EdgeInsets.only(top: 6.0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.chat_bubble,
                                        size: 14,
                                        color: Colors.green[600],
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        'Existing chat available - Tap to continue conversation',
                                        style: TextStyle(
                                          fontSize: 11,
                                          color: Colors.green[600],
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }
                              return const SizedBox.shrink();
                            },
                          ),
                        // Show last activity info when chat is active
                        if (support.chatStatus == 'open' &&
                            support.lastActivity != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.access_time,
                                  size: 14,
                                  color: Colors.grey[600],
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  'Last active: ${DateFormat('dd MMM yyyy, hh:mm a').format(DateTime.fromMillisecondsSinceEpoch(support.lastActivity!))}',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        // Show professional contact info when available
                        if (support.assinedProfessionalId != null &&
                            support.assinedProfessionalId!.isNotEmpty &&
                            (support.assinedProfessionalphone != null ||
                                support.assinedProfessionalemail != null))
                          Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Container(
                              padding: const EdgeInsets.all(12.0),
                              decoration: BoxDecoration(
                                color: Colors.blue[50],
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: Colors.blue[200]!,
                                  width: 1,
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.contact_phone,
                                        size: 16,
                                        color: Colors.blue[700],
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        'Professional Contact Info:',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.blue[700],
                                        ),
                                      ),
                                    ],
                                  ),
                                  if (support.assinedProfessionalemail != null)
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        top: 4.0,
                                        left: 22.0,
                                      ),
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.email,
                                            size: 14,
                                            color: Colors.grey[600],
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            support.assinedProfessionalemail!,
                                            style: TextStyle(
                                              fontSize: 11,
                                              color: Colors.grey[600],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  if (support.assinedProfessionalphone != null)
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        top: 2.0,
                                        left: 22.0,
                                      ),
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.phone,
                                            size: 14,
                                            color: Colors.grey[600],
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            support.assinedProfessionalphone!,
                                            style: TextStyle(
                                              fontSize: 11,
                                              color: Colors.grey[600],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        // Show professional assignment info
                        if (support.assinedProfessionalId != null &&
                            support.assinedProfessionalId!.isNotEmpty &&
                            support.lastUpdated != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 6.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.person_add,
                                  size: 14,
                                  color: Colors.grey[600],
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  'Professional assigned: ${DateFormat('dd MMM yyyy').format(DateTime.fromMillisecondsSinceEpoch(support.lastUpdated!))}',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color:
                                    support.adminApprovalStatus == 'approved'
                                        ? Colors.green[100]
                                        : support.adminApprovalStatus ==
                                            'rejected'
                                        ? Colors.red[100]
                                        : Colors.orange[100],
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.verified_user, size: 16),
                                  const SizedBox(width: 4),
                                  Text(
                                    'Admin: ${support.adminApprovalStatus.capitalizeFirst ?? ''}',
                                    style: TextStyle(
                                      color:
                                          support.adminApprovalStatus ==
                                                  'approved'
                                              ? Colors.green[800]
                                              : support.adminApprovalStatus ==
                                                  'rejected'
                                              ? Colors.red[800]
                                              : Colors.orange[800],
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (support.adminApprovalStatus == 'approved')
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color:
                                      (support.assinedProfessionalStatus !=
                                                  null &&
                                              support.assinedProfessionalStatus ==
                                                  'approved')
                                          ? Colors.green[100]
                                          : (support.assinedProfessionalStatus !=
                                                  null &&
                                              support.assinedProfessionalStatus ==
                                                  'rejected')
                                          ? Colors.red[100]
                                          : Colors.blue[100],
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(Icons.person, size: 16),
                                    const SizedBox(width: 4),
                                    Text(
                                      'Professional: '
                                      '${support.assinedProfessionalStatus?.capitalizeFirst ?? 'Not assigned'}',
                                      style: TextStyle(
                                        color:
                                            (support.assinedProfessionalStatus !=
                                                        null &&
                                                    support.assinedProfessionalStatus ==
                                                        'approved')
                                                ? Colors.green[800]
                                                : (support.assinedProfessionalStatus !=
                                                        null &&
                                                    support.assinedProfessionalStatus ==
                                                        'rejected')
                                                ? Colors.red[800]
                                                : Colors.blue[800],
                                        fontWeight: FontWeight.w600,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                        // NOTE: Add explanation below admin status row
                        Padding(
                          padding: const EdgeInsets.only(
                            top: 6.0,
                            left: 2.0,
                            right: 2.0,
                          ),
                          child: Text(
                            'Note: The admin will assign this issue to the concerned professionals. Please wait until a professional approves your request. Once approved, you can chat with the professional here and provide your rating and feedback about your experience.',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[700],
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
        ),
      );
    });
  }
}
