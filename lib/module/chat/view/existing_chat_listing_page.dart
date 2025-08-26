import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:nook_by_the_deccan_forum/data/models/chat/chat_message_model.dart';
import 'package:nook_by_the_deccan_forum/module/chat/controller/chat_message_controller.dart';
import 'package:nook_by_the_deccan_forum/module/chat/view/all_user_list_chat_page.dart';
import 'package:nook_by_the_deccan_forum/module/chat/view/chat_box_page.dart';

class ExistingChatListingPage extends StatelessWidget {
  ExistingChatListingPage({super.key});

  final ChatMessageController controller = Get.put(ChatMessageController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Chats',
          style: TextStyle(
            color: Color(0xFF222B45),
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        centerTitle: true,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 600;
          final horizontalPadding = isMobile ? 8.0 : constraints.maxWidth * 0.2;
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 12,
                  ),
                  child: TextField(
                    controller: TextEditingController(
                      text: controller.searchText.value,
                    ),
                    onChanged: controller.setSearchText,
                    decoration: InputDecoration(
                      hintText: 'Search chats',
                      prefixIcon: const Icon(
                        Icons.search,
                        color: Color(0xFF8F9BB3),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 0,
                        horizontal: 16,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Obx(() {
                    final chats = controller.filteredChats;
                    if (chats.isEmpty) {
                      return const Center(child: Text('No chats found'));
                    }
                    return ListView.separated(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      itemCount: chats.length,
                      separatorBuilder:
                          (context, index) => const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final chat = chats[index];
                        return _ChatTile(chat: chat);
                      },
                    );
                  }),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.to(() => AllUserListChatPage());
        },
        backgroundColor: const Color(0xFF3366FF),
        tooltip: 'Start New Chat',
        child: const Icon(Icons.chat, color: Colors.white),
      ),
    );
  }
}

class _ChatTile extends StatelessWidget {
  final ChatMessageModel chat;

  const _ChatTile({required this.chat});

  String _formatTime(DateTime time) {
    return DateFormat('HH:mm').format(time); // Always 24-hour format
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      elevation: 2,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          Get.to(() => ChatBoxPage(chat: chat));
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              Stack(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundImage:
                        chat.senderAvatarUrl != null &&
                                chat.senderAvatarUrl!.isNotEmpty
                            ? NetworkImage(chat.senderAvatarUrl!)
                            : null,
                    child:
                        (chat.senderAvatarUrl == null ||
                                chat.senderAvatarUrl!.isEmpty)
                            ? const Icon(Icons.person, size: 28)
                            : null,
                  ),
                  if (chat.isOnline)
                    Positioned(
                      bottom: 2,
                      right: 2,
                      child: Container(
                        width: 14,
                        height: 14,
                        decoration: BoxDecoration(
                          color: const Color(0xFF00D68F),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      chat.senderName.isNotEmpty
                          ? chat.senderName
                          : chat.nookName,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Color(0xFF222B45),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      chat.lastMessage ?? chat.message,
                      style: const TextStyle(
                        fontSize: 15,
                        color: Color(0xFF8F9BB3),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    _formatTime(chat.lastMessageTime),
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF8F9BB3),
                    ),
                  ),
                  const SizedBox(height: 8),
                  if ((chat.unreadCount ?? 0) > 0)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF3366FF),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        chat.unreadCount.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
