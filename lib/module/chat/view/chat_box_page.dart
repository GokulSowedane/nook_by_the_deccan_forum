import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/chat/chat_message_model.dart';
import 'package:nook_by_the_deccan_forum/module/chat/controller/chat_message_controller.dart';
import 'package:nook_by_the_deccan_forum/module/user/controller/user_profile_controller.dart';

class ChatBoxPage extends StatefulWidget {
  final ChatMessageModel chat;
  const ChatBoxPage({super.key, required this.chat});

  @override
  State<ChatBoxPage> createState() => _ChatBoxPageState();
}

class _ChatBoxPageState extends State<ChatBoxPage> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  late final ChatMessageController chatController;
  late final UserProfileController userProfileController;

  @override
  void initState() {
    super.initState();
    chatController = Get.find<ChatMessageController>();
    userProfileController = Get.find<UserProfileController>();
    chatController.listenToMessages(widget.chat.id);
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    chatController.stopListeningToMessages();
    super.dispose();
  }

  void _sendMessage() async {
    final text = _messageController.text.trim();
    if (text.isNotEmpty) {
      final sender = userProfileController.userProfile.value;
      if (sender == null) return;
      await chatController.sendMessage(
        chatRoomId: widget.chat.id,
        message: text,
        sender: sender,
        nookId: widget.chat.nookId,
        nookName: widget.chat.nookName,
      );
      _messageController.clear();
      Future.delayed(const Duration(milliseconds: 100), () {
        if (_scrollController.hasClients) {
          _scrollController.animateTo(
            _scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
          );
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: Row(
          children: [
            widget.chat.senderAvatarUrl != null &&
                    widget.chat.senderAvatarUrl!.isNotEmpty
                ? CircleAvatar(
                  backgroundImage: NetworkImage(widget.chat.senderAvatarUrl!),
                  radius: 20,
                )
                : const CircleAvatar(radius: 20, child: Icon(Icons.person)),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.chat.senderName,
                  style: const TextStyle(
                    color: Color(0xFF222B45),
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                // Replace the hardcoded 'Online' text with a StreamBuilder for presence
                StreamBuilder<DatabaseEvent>(
                  stream:
                      FirebaseDatabase.instance
                          .ref('status/${widget.chat.senderId}')
                          .onValue,
                  builder: (context, snapshot) {
                    String statusText = 'Offline';
                    if (snapshot.hasData &&
                        snapshot.data!.snapshot.value != null) {
                      final data = Map<String, dynamic>.from(
                        snapshot.data!.snapshot.value as Map,
                      );
                      if (data['state'] == 'online') {
                        statusText = 'Online';
                      } else if (data['state'] == 'offline') {
                        statusText = 'Offline';
                      }
                    }
                    return Text(
                      statusText,
                      style: const TextStyle(
                        color: Color(0xFF00D68F),
                        fontSize: 13,
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Obx(() {
                final messages = chatController.currentMessages;
                return ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 16,
                  ),
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final msg = messages[index];
                    final isMe =
                        userProfileController.userProfile.value?.userUID ==
                        msg.senderId;
                    return Align(
                      alignment:
                          isMe ? Alignment.centerRight : Alignment.centerLeft,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          decoration: BoxDecoration(
                            color: isMe ? Colors.blue[100] : Colors.grey[200],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(msg.message),
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5F6FA),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: TextField(
                        controller: _messageController,
                        minLines: 1,
                        maxLines: 4,
                        decoration: const InputDecoration(
                          hintText: 'Type a message...',
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.send, color: Color(0xFF3366FF)),
                    onPressed: _sendMessage,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
