import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/industry_professionals/controller/industry_professional_chat_controller.dart';

class IndustyProfessionalChatPage extends StatefulWidget {
  final bool isProfessional; // true if this side is professional, false if user
  final String supportRequestId; // Firestore doc ID for AskForSupportModel
  final String nookId; // Nook ID for context
  final String userId; // Current user ID
  final String userName; // Current user name
  final String? userAvatarUrl; // Current user avatar
  const IndustyProfessionalChatPage({
    super.key,
    this.isProfessional = true,
    required this.supportRequestId,
    required this.nookId,
    required this.userId,
    required this.userName,
    this.userAvatarUrl,
  });

  @override
  State<IndustyProfessionalChatPage> createState() =>
      _IndustyProfessionalChatPageState();
}

class _IndustyProfessionalChatPageState
    extends State<IndustyProfessionalChatPage> {
  late IndustryProfessionalChatController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(IndustryProfessionalChatController());
    controller.initializeChat(
      supportRequestId: widget.supportRequestId,
      nookId: widget.nookId,
      userId: widget.userId,
      userName: widget.userName,
      userAvatarUrl: widget.userAvatarUrl,
      isProfessional: widget.isProfessional,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      print(
        'Building chat page - isProfessional: ${widget.isProfessional}, proName: ${controller.proName.value}, proDesignation: ${controller.proDesignation.value}',
      );

      if (controller.isLoading.value) {
        return const Scaffold(
          backgroundColor: Color(0xFFF6F7FB),
          body: SafeArea(child: Center(child: CircularProgressIndicator())),
        );
      }

      return Scaffold(
        backgroundColor: const Color(0xFFF6F7FB),
        body: SafeArea(
          child: Stack(
            children: [
              Column(
                children: [
                  // Dynamic Header Card - Shows Professional or User details based on who is chatting
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 18,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.08),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(24),
                        bottomRight: Radius.circular(24),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          radius: 28,
                          backgroundImage:
                              widget.isProfessional
                                  ? (controller.proAvatarUrl.value.isNotEmpty
                                      ? NetworkImage(
                                        controller.proAvatarUrl.value,
                                      )
                                      : null)
                                  : (widget.userAvatarUrl != null
                                      ? NetworkImage(widget.userAvatarUrl!)
                                      : null),
                          child:
                              widget.isProfessional
                                  ? (controller.proAvatarUrl.value.isEmpty
                                      ? const Icon(Icons.person, size: 32)
                                      : null)
                                  : (widget.userAvatarUrl == null
                                      ? const Icon(Icons.person, size: 32)
                                      : null),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.isProfessional
                                    ? (controller.proName.value.isNotEmpty
                                        ? controller.proName.value
                                        : 'Loading...')
                                    : widget.userName,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                widget.isProfessional
                                    ? (controller
                                            .proDesignation
                                            .value
                                            .isNotEmpty
                                        ? controller.proDesignation.value
                                        : 'Loading...')
                                    : (controller
                                            .supportRequest
                                            .value
                                            ?.typeOfSuppport ??
                                        'User'),
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[700],
                                ),
                              ),
                              if (widget.isProfessional &&
                                  controller.proHourlyRate.value > 0)
                                Text(
                                  'Hourly Rate: \$${controller.proHourlyRate.value.toStringAsFixed(2)}',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.green[700],
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              if (!widget.isProfessional &&
                                  controller.supportRequest.value != null)
                                Text(
                                  'Support Type: ${controller.supportRequest.value!.typeOfSuppport}',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey[600],
                                  ),
                                ),
                            ],
                          ),
                        ),
                        if (!controller.chatClosed.value)
                          Container(
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFFFF6B6B), Color(0xFFFF8E8E)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(
                                    0xFFFF6B6B,
                                  ).withOpacity(0.3),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                borderRadius: BorderRadius.circular(12),
                                onTap: controller.closeChat,
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(
                                        Icons.close_rounded,
                                        color: Colors.white,
                                        size: 20,
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        'Close Chat',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  // Messages List
                  Expanded(
                    child: Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFFF6F7FB), Color(0xFFE9ECF3)],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                      child: Stack(
                        children: [
                          ListView.builder(
                            reverse: true,
                            padding: const EdgeInsets.only(top: 16, bottom: 8),
                            itemCount: controller.messages.length,
                            itemBuilder: (context, index) {
                              final msg =
                                  controller.messages[controller
                                          .messages
                                          .length -
                                      1 -
                                      index];
                              final isMe = msg.senderId == widget.userId;
                              return Align(
                                alignment:
                                    isMe
                                        ? Alignment.centerRight
                                        : Alignment.centerLeft,
                                child: Container(
                                  margin: EdgeInsets.only(
                                    left: isMe ? 60 : 12,
                                    right: isMe ? 12 : 60,
                                    top: 6,
                                    bottom: 6,
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 12,
                                    horizontal: 16,
                                  ),
                                  decoration: BoxDecoration(
                                    color:
                                        isMe
                                            ? Colors.blueAccent.withOpacity(
                                              0.85,
                                            )
                                            : Colors.white,
                                    borderRadius: BorderRadius.only(
                                      topLeft: const Radius.circular(18),
                                      topRight: const Radius.circular(18),
                                      bottomLeft: Radius.circular(
                                        isMe ? 18 : 4,
                                      ),
                                      bottomRight: Radius.circular(
                                        isMe ? 4 : 18,
                                      ),
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.withOpacity(0.10),
                                        blurRadius: 6,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        isMe
                                            ? CrossAxisAlignment.end
                                            : CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        msg.message,
                                        style: TextStyle(
                                          color:
                                              isMe
                                                  ? Colors.white
                                                  : Colors.black87,
                                          fontSize: 16,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        controller.formatTimestamp(
                                          msg.timestamp,
                                        ),
                                        style: TextStyle(
                                          color:
                                              isMe
                                                  ? Colors.white70
                                                  : Colors.grey[600],
                                          fontSize: 11,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                          // Chat Closed Overlay
                          if (controller.chatClosed.value)
                            Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Colors.red.withOpacity(0.1),
                                    Colors.orange.withOpacity(0.05),
                                  ],
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                ),
                              ),
                              child: Center(
                                child: Container(
                                  margin: const EdgeInsets.all(20),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 24,
                                    vertical: 16,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(16),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.withOpacity(0.15),
                                        blurRadius: 12,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(12),
                                        decoration: BoxDecoration(
                                          color: const Color(
                                            0xFFFF6B6B,
                                          ).withOpacity(0.1),
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.chat_bubble_outline_rounded,
                                          color: Color(0xFFFF6B6B),
                                          size: 32,
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      const Text(
                                        'Chat Closed',
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFFFF6B6B),
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        widget.isProfessional
                                            ? 'This support session has been closed by you.'
                                            : 'This support session has been closed.',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.grey[600],
                                        ),
                                      ),
                                      if (!widget.isProfessional)
                                        const SizedBox(height: 8),
                                      if (!widget.isProfessional)
                                        const Text(
                                          'You can now provide a review for the professional.',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Color(0xFFFF6B6B),
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  // Message Input
                  if (!controller.chatClosed.value)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(12, 8, 12, 16),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.10),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: controller.messageController,
                                enabled: !controller.chatClosed.value,
                                decoration: const InputDecoration(
                                  hintText: 'Type a message...',
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 16,
                                  ),
                                ),
                                onSubmitted: (_) => controller.sendMessage(),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(
                                Icons.send,
                                color: Colors.blueAccent,
                              ),
                              onPressed:
                                  controller.chatClosed.value
                                      ? null
                                      : controller.sendMessage,
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
              if (controller.showReviewDialog.value)
                _ReviewDialog(
                  onSubmit: controller.submitReview,
                  avatarUrl: controller.proAvatarUrl.value,
                  proName: controller.proName.value,
                ),
            ],
          ),
        ),
      );
    });
  }
}

class _ReviewDialog extends StatefulWidget {
  final void Function(double rating, String review) onSubmit;
  final String avatarUrl;
  final String proName;
  const _ReviewDialog({
    required this.onSubmit,
    required this.avatarUrl,
    required this.proName,
  });

  @override
  State<_ReviewDialog> createState() => _ReviewDialogState();
}

class _ReviewDialogState extends State<_ReviewDialog> {
  double _rating = 5;
  final TextEditingController _reviewController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Material(
        color: Colors.black54,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 32, vertical: 120),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 32,
                backgroundImage: NetworkImage(widget.avatarUrl),
              ),
              const SizedBox(height: 12),
              Text(
                widget.proName,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  5,
                  (i) => IconButton(
                    icon: Icon(
                      i < _rating ? Icons.star : Icons.star_border,
                      color: Colors.amber,
                    ),
                    onPressed: () => setState(() => _rating = i + 1.0),
                    iconSize: 28,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ),
              ),
              TextField(
                controller: _reviewController,
                decoration: const InputDecoration(
                  hintText: 'Write your review...',
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                ),
                minLines: 2,
                maxLines: 4,
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Cancel'),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      widget.onSubmit(_rating, _reviewController.text.trim());
                    },
                    child: const Text('Submit'),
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
