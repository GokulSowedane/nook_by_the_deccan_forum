import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/module/chat/controller/chat_message_controller.dart';
import 'package:nook_by_the_deccan_forum/module/chat/view/chat_box_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/nook_data_home_controller.dart';
import 'package:nook_by_the_deccan_forum/module/user/controller/user_profile_controller.dart';

class AllUserListChatPage extends StatefulWidget {
  const AllUserListChatPage({super.key});

  @override
  State<AllUserListChatPage> createState() => _AllUserListChatPageState();
}

class _AllUserListChatPageState extends State<AllUserListChatPage> {
  late final ChatMessageController chatController;
  late final NookDataHomeController nookDataController;

  @override
  void initState() {
    super.initState();
    chatController = Get.put(ChatMessageController());
    nookDataController = Get.find<NookDataHomeController>();
    _fetchUsers();
  }

  Future<void> _fetchUsers() async {
    final nook = nookDataController.nookModel.value;
    if (nook != null && nook.users.isNotEmpty) {
      await chatController.fetchNookUsers(nook.users);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('All Users in Nook')),
      body: Obx(() {
        if (chatController.isLoadingNookUsers.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (chatController.nookUsers.isEmpty) {
          return const Center(child: Text('No users found in this nook.'));
        }
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search users...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 0,
                    horizontal: 16,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                      width: 2,
                      color: Color(0xFFf4f4f4),
                    ),
                    borderRadius: BorderRadius.circular(30.0),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                      width: 2,
                      color: Color(0xFF4F8FFF),
                    ),
                    borderRadius: BorderRadius.circular(30.0),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                ),
                onChanged:
                    (value) => chatController.nookUserSearchQuery.value = value,
              ),
            ),
            Expanded(
              child:
                  chatController.filteredNookUsers.isEmpty
                      ? const Center(child: Text('No users found.'))
                      : ListView.separated(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        itemCount: chatController.filteredNookUsers.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 8),
                        itemBuilder: (context, index) {
                          final user = chatController.filteredNookUsers[index];
                          return Card(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 2,
                            color: Colors.white,
                            child: ListTile(
                              leading:
                                  user.userImageURL != null &&
                                          user.userImageURL!.isNotEmpty
                                      ? CircleAvatar(
                                        backgroundImage: NetworkImage(
                                          user.userImageURL!,
                                        ),
                                        radius: 28,
                                        backgroundColor: Colors.blue[50],
                                      )
                                      : const CircleAvatar(
                                        radius: 28,
                                        child: Icon(Icons.person),
                                      ),
                              title: Text(
                                '${user.firstName ?? ''} ${user.lastName ?? ''}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (user.emailId != null &&
                                      user.emailId!.isNotEmpty)
                                    Text(
                                      user.emailId!,
                                      style: const TextStyle(fontSize: 13),
                                    ),
                                  if (user.profession != null &&
                                      user.profession!.isNotEmpty)
                                    Text(
                                      user.profession!,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        color: Colors.black54,
                                      ),
                                    ),
                                ],
                              ),
                              onTap: () async {
                                final userProfileController =
                                    Get.find<UserProfileController>();
                                final currentUser =
                                    userProfileController.userProfile.value;
                                if (currentUser == null ||
                                    currentUser.userUID == null ||
                                    user.userUID == null) {
                                  Get.snackbar(
                                    'Error',
                                    'User information not available',
                                  );
                                  return;
                                }
                                // Generate chatRoomId (sorted UIDs)
                                final List<String> userIds = [
                                  currentUser.userUID!,
                                  user.userUID!,
                                ];
                                userIds.sort();
                                final chatRoomId = userIds.join('_');
                                // Check if chat already exists
                                final existingChat = chatController.chatList
                                    .firstWhereOrNull(
                                      (c) => c.id == chatRoomId,
                                    );
                                if (existingChat != null) {
                                  Get.to(() => ChatBoxPage(chat: existingChat));
                                } else {
                                  final nook =
                                      nookDataController.nookModel.value;
                                  if (nook == null) {
                                    Get.snackbar(
                                      'Error',
                                      'Nook information not available',
                                    );
                                    return;
                                  }
                                  final newChat = await chatController
                                      .createChatRoomWithUser(
                                        user,
                                        nook.docID,
                                        nook.nookName,
                                      );
                                  Get.to(() => ChatBoxPage(chat: newChat));
                                }
                              },
                            ),
                          );
                        },
                      ),
            ),
          ],
        );
      }),
    );
  }
}
