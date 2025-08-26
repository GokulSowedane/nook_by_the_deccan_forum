import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/core/widgets/network_cache_image_widget.dart';
import 'package:nook_by_the_deccan_forum/data/models/community_post_model/community_post_model.dart';
import 'package:nook_by_the_deccan_forum/data/models/nook_home/social_feeds_comment_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/comment_controller.dart';

class CommunityCommentPage extends StatelessWidget {
  final String userId;
  final String username;
  final String userImage;
  final CommunityPostModel post;
  final VoidCallback? onCommentAdded;

  CommunityCommentPage({
    required this.userId,
    required this.username,
    required this.userImage,
    required this.post,
    this.onCommentAdded,
    super.key,
  });

  final CommentController controller = Get.put(CommentController());
  final TextEditingController textEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // Load real-time comments
    controller.loadCommentsForCommunityPost(userId, post);

    return Scaffold(
      appBar: AppBar(title: const Text('Comments')),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (controller.comments.isEmpty) {
                  return const Center(child: Text('No comments'));
                }

                return ListView.builder(
                  itemCount: controller.comments.length,
                  itemBuilder: (context, index) {
                    final SocialFeedsCommentModel comment =
                        controller.comments[index];
                    return CommentCardWidget(
                      comment: comment,
                      currentUserId: userId,
                      onLikeTap: () {
                        if (comment.id != null) {
                          controller.toggleLikeOnComment(
                            commentId: comment.id!,
                            postModel: post,
                          );
                        }
                      },
                    );
                  },
                );
              }),
            ),
            _buildAddCommentInput(),
          ],
        ),
      ),
    );
  }

  Widget _buildAddCommentInput() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      color: Colors.grey[100],
      child: Row(
        children: [
          Expanded(
            child: TextFormField(
              controller: textEditingController,
              onChanged: (val) => controller.commentTextController.value = val,
              decoration: InputDecoration(
                hintText: "Post your comment...",
                filled: true,
                fillColor: Colors.white,
                errorBorder: OutlineInputBorder(
                  borderSide: const BorderSide(width: 2, color: Colors.red),
                  borderRadius: BorderRadius.circular(10.0),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(
                    width: 2,
                    color: Color(0xFFf4f4f4),
                  ),
                  borderRadius: BorderRadius.circular(10.0),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(
                    width: 2,
                    color: Color(0xFFf4f4f4),
                  ),
                  borderRadius: BorderRadius.circular(10.0),
                ),
                border: OutlineInputBorder(
                  borderSide: const BorderSide(
                    width: 2,
                    color: Color(0xFFf4f4f4),
                  ),
                  borderRadius: BorderRadius.circular(10.0),
                ),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.send, color: ColorConstant.nookBlue),
            onPressed: () {
              controller.addCommentToCommunityPost(
                userId,
                username,
                userImage,
                post,
              );
              textEditingController.clear(); // Clear field visually
              // Notify parent that a comment was added
              onCommentAdded?.call();
            },
          ),
        ],
      ),
    );
  }
}

class CommentCardWidget extends StatelessWidget {
  final SocialFeedsCommentModel comment;
  final String currentUserId;
  final VoidCallback? onLikeTap;

  const CommentCardWidget({
    super.key,
    required this.comment,
    required this.currentUserId,
    this.onLikeTap,
  });

  @override
  Widget build(BuildContext context) {
    final isLiked = comment.likes.contains(currentUserId);

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NetworkCacheImageWidget(
              networkImageUrl: comment.userImage,
              height: 50,
              width: 50,
              radius: 30,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name + Time
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        comment.username,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        timeAgo(comment.createdAt),
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  // Comment Text
                  Text(comment.text, style: const TextStyle(fontSize: 14)),
                  const SizedBox(height: 10),
                  // Like Button and Count
                  Row(
                    children: [
                      InkWell(
                        onTap: onLikeTap,
                        child: Row(
                          children: [
                            Icon(
                              isLiked
                                  ? Icons.thumb_up
                                  : Icons.thumb_up_alt_outlined,
                              size: 18,
                              color: isLiked ? Colors.blue : Colors.grey,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              comment.likes.length.toString(),
                              style: const TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ],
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

String timeAgo(Timestamp timestamp) {
  final difference = DateTime.now().difference(timestamp.toDate());

  if (difference.inSeconds < 60) return 'Just now';
  if (difference.inMinutes < 60) return '${difference.inMinutes} min ago';
  if (difference.inHours < 24) return '${difference.inHours} hrs ago';
  if (difference.inDays < 7) return '${difference.inDays} days ago';

  return '${timestamp.toDate().day}/${timestamp.toDate().month}/${timestamp.toDate().year}';
}
