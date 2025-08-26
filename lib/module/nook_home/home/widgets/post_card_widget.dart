import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/nook_home/socal_feeds_post_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/social_feeds_post_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/view/comment_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/view/report_post_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/widgets/expanded_text_widget.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/widgets/web_preview_widget.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/social%20feeds%20post/edit_post/view/edit_text_post_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/social%20feeds%20post/edit_post/view/edit_web_url_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/social%20feeds%20post/edit_post/view/edit_youtube_url_page.dart';
import 'package:nook_by_the_deccan_forum/module/user/controller/user_profile_controller.dart';
import 'package:nook_by_the_deccan_forum/module/user_home/controller/nook_change_controller.dart';

import '../../social feeds post/create_post/widget/poll_feeds_tile_widget.dart';
import '../../social feeds post/create_post/widget/youtube_video_player.dart';
import '../../social feeds post/edit_post/view/edit_image_post_page.dart';

class PostCard extends StatelessWidget {
  final SocialFeedsPostModel post;

  const PostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SocialFeedsPostController>();
    final userController = Get.find<UserProfileController>();
    final currentUser = FirebaseAuth.instance.currentUser!.uid;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER
            Row(
              children: [
                CircleAvatar(
                  backgroundImage: CachedNetworkImageProvider(post.userImage),
                  radius: 20,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        post.username,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        controller.getTimeAgo(post.createdAt),
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                PopupMenuButton<String>(
                  onSelected: (value) {},
                  itemBuilder:
                      (context) => [
                        if (post.userId == currentUser)
                          PopupMenuItem(
                            value: 'edit',
                            child: const Text("Edit"),
                            onTap: () {
                              if (post.type == PostType.text) {
                                Get.to(
                                  () => EditTextPostPage(
                                    socialFeedsPostModel: post,
                                  ),
                                );
                              }
                              if (post.type == PostType.image) {
                                Get.to(
                                  () => EditImagePostPage(postModel: post),
                                );
                              }
                              if (post.type == PostType.youtube) {
                                Get.to(
                                  () => EditYoutubePostPage(
                                    socialFeedsPostModel: post,
                                  ),
                                );
                              }
                              if (post.type == PostType.web) {
                                Get.to(
                                  () => EditWebUrlPostPage(
                                    socialFeedsPostModel: post,
                                  ),
                                );
                              }
                            },
                          ),
                        if (post.userId == currentUser)
                          PopupMenuItem(
                            value: 'delete',
                            child: const Text("Delete"),
                            onTap: () {
                              Future.delayed(
                                const Duration(milliseconds: 200),
                                // ignore: use_build_context_synchronously
                                () => _confirmDeletePost(context, post),
                              );
                            },
                          ),
                        PopupMenuItem(
                          value: 'report',
                          child: const Text("Report"),
                          onTap: () {
                            final nookId =
                                Get.find<NookChangeController>()
                                    .currentCommunityId;
                            Get.to(
                              () => ReportPostPage(
                                postId: post.id,
                                nookId: nookId,
                              ),
                            );
                          },
                        ),
                      ],
                  icon: const Icon(Icons.more_vert),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // CONTENT TEXT
            if (post.content.isNotEmpty && post.type != PostType.text)
              Text(
                post.content,
                maxLines: 10,
                style: const TextStyle(fontSize: 15),
              ),

            const SizedBox(height: 10),

            // MEDIA
            _buildPostWidget(post),

            const SizedBox(height: 40),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Obx(() {
                  final isLiked = controller.postLikes[post.id]?.value ?? false;
                  final likeCount = controller.likeCounts[post.id]?.value ?? 0;
                  return GestureDetector(
                    onTap: () => controller.toggleLike(post),
                    child: _iconWithText(
                      isLiked ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
                      likeCount.toString(),
                    ),
                  );
                }),
                Obx(() {
                  final commentCount =
                      controller.commentCounts[post.id]?.value ?? post.comments;
                  return GestureDetector(
                    onTap: () {
                      final data = userController.userProfile.value!;
                      Get.to(
                        () => CommentPage(
                          post: post,
                          userId: data.userUID!,
                          username: "${data.firstName} ${data.lastName}",
                          userImage: data.userImageURL!,
                        ),
                      );
                    },
                    child: _iconWithText(
                      Icons.comment_outlined,
                      commentCount.toString(),
                    ),
                  );
                }),
                GestureDetector(
                  onTap: () {
                    // TODO: Share logic
                  },
                  child: _iconWithText(Icons.share_outlined, 'Share'),
                ),
              ],
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _iconWithText(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, size: 20),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 14)),
      ],
    );
  }

  Widget _buildPostWidget(SocialFeedsPostModel post) {
    switch (post.type) {
      case PostType.image:
        return ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: CachedNetworkImage(
            imageUrl: post.mediaUrl ?? '',
            fit: BoxFit.cover,
            height: 400,
            width: double.infinity,
          ),
        );
      case PostType.youtube:
        return Container(
          height: 200,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
          child: YouTubeVideoPlayer(videoUrl: post.mediaUrl!),
        );
      case PostType.web:
        return Container(
          height: 450,
          padding: const EdgeInsets.all(8),
          child: WebPreviewWidget(url: post.mediaUrl!),
        );
      case PostType.video:
        return Container(
          height: 400,
          color: Colors.black12,
          child: const Icon(Icons.videocam, size: 40),
        );
      case PostType.poll:
        return PollFeedWidget(post: post);
      case PostType.text:
        return ExpandableTextWidget(text: post.content);
    }
  }
}

Future<void> _confirmDeletePost(
  BuildContext context,
  SocialFeedsPostModel post,
) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder:
        (context) => AlertDialog(
          title: const Text('Delete Post'),
          content: const Text('Are you sure you want to delete this post?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Delete', style: TextStyle(color: Colors.red)),
            ),
          ],
        ),
  );

  if (confirmed == true) {
    final controller = Get.find<SocialFeedsPostController>();
    await controller.deletePost(context: context, postId: post.id);
  }
}
