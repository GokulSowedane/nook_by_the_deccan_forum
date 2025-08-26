import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/data/models/community_post_model/community_post_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/visit_community/controller/community_post_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/visit_community/view/community_comment_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/visit_community/view/community_post_report_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/visit_community/view/create_community_post_page.dart';
import 'package:nook_by_the_deccan_forum/module/user/controller/user_profile_controller.dart';

class VisitCommunityMainPage extends StatefulWidget {
  const VisitCommunityMainPage({super.key});

  @override
  State<VisitCommunityMainPage> createState() => _VisitCommunityMainPageState();
}

class _VisitCommunityMainPageState extends State<VisitCommunityMainPage> {
  final CommunityPostController _postController = Get.put(
    CommunityPostController(),
  );
  final UserProfileController _userController =
      Get.find<UserProfileController>();

  List<CommunityPostModel> get myQuestions =>
      _postController.posts
          .where(
            (post) => post.userId == FirebaseAuth.instance.currentUser?.uid,
          )
          .toList();

  List<CommunityPostModel> get otherQuestions =>
      _postController.posts
          .where(
            (post) => post.userId != FirebaseAuth.instance.currentUser?.uid,
          )
          .toList();

  void _navigateToCreatePost() {
    Get.to(() => const CreateCommunityPostPage());
  }

  void _navigateToComments(CommunityPostModel post) {
    final user = _userController.userProfile.value;
    if (user == null) return;

    Get.to(
      () => CommunityCommentPage(
        post: post,
        userId: user.userUID!,
        username: "${user.firstName} ${user.lastName}",
        userImage: user.userImageURL!,
        onCommentAdded: () {
          // Refresh posts when a comment is added to update comment counts
          _postController.fetchPosts();
        },
      ),
    )?.then((_) {
      // Also refresh posts when returning from comment page to ensure data is up to date
      _postController.fetchPosts();
    });
  }

  Widget _buildSectionHeader(String title) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: ColorConstant.nookBlue,
            ),
          ),
          const SizedBox(height: 4),
          const Divider(height: 1, thickness: 1),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Community')),
      body: Obx(() {
        if (_postController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return RefreshIndicator(
          onRefresh: _postController.fetchPosts,
          child: ListView(
            children: [
              // My Questions Section
              _buildSectionHeader('My questions'),
              if (myQuestions.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Center(
                    child: Text(
                      'You haven\'t asked any questions yet',
                      style: TextStyle(color: Colors.grey[600], fontSize: 14),
                    ),
                  ),
                )
              else
                ...myQuestions.map(
                  (post) => CommunityPostCard(
                    post: post,
                    onCommentTap: () => _navigateToComments(post),
                  ),
                ),

              // Other Users' Questions Section
              _buildSectionHeader('Other user\'s questions'),
              if (otherQuestions.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Center(
                    child: Text(
                      'No questions from other users yet',
                      style: TextStyle(color: Colors.grey[600], fontSize: 14),
                    ),
                  ),
                )
              else
                ...otherQuestions.map(
                  (post) => CommunityPostCard(
                    post: post,
                    onCommentTap: () => _navigateToComments(post),
                  ),
                ),
            ],
          ),
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToCreatePost,
        backgroundColor: ColorConstant.nookBlue,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add_comment),
      ),
    );
  }
}

class CommunityPostCard extends StatelessWidget {
  final CommunityPostModel post;
  final VoidCallback onCommentTap;

  const CommunityPostCard({
    super.key,
    required this.post,
    required this.onCommentTap,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CommunityPostController>();
    final currentUserId = FirebaseAuth.instance.currentUser?.uid;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User info and timestamp
            Row(
              children: [
                CircleAvatar(
                  backgroundImage: CachedNetworkImageProvider(post.userImage),
                  radius: 28,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        post.username,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        controller.getTimeAgo(post.createdAt),
                        style: TextStyle(color: Colors.grey[600], fontSize: 14),
                      ),
                    ],
                  ),
                ),
                // More options menu
                PopupMenuButton<String>(
                  icon: const Icon(Icons.more_vert, color: Colors.grey),
                  onSelected:
                      (value) => _handleMenuAction(value, post, controller),
                  itemBuilder:
                      (context) => _buildMenuItems(post, currentUserId),
                ),
              ],
            ),
            const SizedBox(height: 20),
            // Post content
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Text(
                post.content,
                style: const TextStyle(fontSize: 17, height: 1.5),
              ),
            ),

            const SizedBox(height: 20),
            // Like and Comment buttons
            Container(
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: Colors.grey[200]!, width: 1),
                ),
              ),
              padding: const EdgeInsets.only(top: 16),
              child: Row(
                children: [
                  // Like button
                  Expanded(
                    child: InkWell(
                      onTap: () => controller.toggleLike(post),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            currentUserId != null &&
                                    post.likes.contains(currentUserId)
                                ? Icons.thumb_up
                                : Icons.thumb_up_outlined,
                            size: 24,
                            color:
                                currentUserId != null &&
                                        post.likes.contains(currentUserId)
                                    ? ColorConstant.nookBlue
                                    : Colors.grey[700],
                          ),
                          const SizedBox(width: 8),
                          Text(
                            post.likeCount.toString(),
                            style: TextStyle(
                              color: Colors.grey[700],
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Vertical divider
                  Container(height: 24, width: 1, color: Colors.grey[200]),
                  // Comment button
                  Expanded(
                    child: InkWell(
                      onTap: onCommentTap,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.comment_outlined,
                            size: 24,
                            color: Colors.grey[700],
                          ),
                          const SizedBox(width: 8),
                          Text(
                            post.commentCount.toString(),
                            style: TextStyle(
                              color: Colors.grey[700],
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<PopupMenuEntry<String>> _buildMenuItems(
    CommunityPostModel post,
    String? currentUserId,
  ) {
    final isOwner = currentUserId == post.userId;
    final items = <PopupMenuEntry<String>>[];

    if (isOwner) {
      // Owner can edit and delete
      items.add(
        const PopupMenuItem<String>(
          value: 'edit',
          child: Row(
            children: [
              Icon(Icons.edit, color: Colors.blue),
              SizedBox(width: 8),
              Text('Edit'),
            ],
          ),
        ),
      );
      items.add(
        const PopupMenuItem<String>(
          value: 'delete',
          child: Row(
            children: [
              Icon(Icons.delete, color: Colors.red),
              SizedBox(width: 8),
              Text('Delete'),
            ],
          ),
        ),
      );
    } else {
      // Other users can report
      items.add(
        const PopupMenuItem<String>(
          value: 'report',
          child: Row(
            children: [
              Icon(Icons.flag, color: Colors.orange),
              SizedBox(width: 8),
              Text('Report'),
            ],
          ),
        ),
      );
    }

    return items;
  }

  void _handleMenuAction(
    String action,
    CommunityPostModel post,
    CommunityPostController controller,
  ) {
    switch (action) {
      case 'edit':
        _showEditDialog(post, controller);
        break;
      case 'delete':
        _showDeleteConfirmation(post, controller);
        break;
      case 'report':
        Get.to(
          () => CommunityPostReportPage(post: post, controller: controller),
        );
        break;
    }
  }

  void _showEditDialog(
    CommunityPostModel post,
    CommunityPostController controller,
  ) {
    final textController = TextEditingController(text: post.content);

    Get.dialog(
      AlertDialog(
        title: const Text('Edit Post'),
        content: TextField(
          controller: textController,
          maxLines: 3,
          decoration: const InputDecoration(
            hintText: 'Edit your post content...',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              final newContent = textController.text.trim();
              if (newContent.isNotEmpty && newContent != post.content) {
                controller.editPost(post, newContent);
                Get.back();
                Get.snackbar('Success', 'Post updated successfully!');
              } else if (newContent.isEmpty) {
                Get.snackbar('Error', 'Post content cannot be empty!');
              } else {
                Get.back();
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmation(
    CommunityPostModel post,
    CommunityPostController controller,
  ) {
    Get.dialog(
      AlertDialog(
        title: const Text('Delete Post'),
        content: const Text(
          'Are you sure you want to delete this post? This action cannot be undone.',
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              controller.deletePost(post);
              Get.back();
              Get.snackbar('Success', 'Post deleted successfully!');
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
