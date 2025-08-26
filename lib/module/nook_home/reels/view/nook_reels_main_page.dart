import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/data/models/nook_home/socal_feeds_post_model.dart';
import 'package:nook_by_the_deccan_forum/data/models/user/user_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/view/nook_home_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/reels/controller/nook_reels_page_controller.dart';
import 'package:nook_by_the_deccan_forum/module/user/controller/user_profile_controller.dart';
import 'package:nook_by_the_deccan_forum/routes/app_routes.dart';
import 'package:video_player/video_player.dart';

class NookReelsMainPage extends StatefulWidget {
  const NookReelsMainPage({super.key});

  @override
  State<NookReelsMainPage> createState() => _NookReelsMainPageState();
}

class _NookReelsMainPageState extends State<NookReelsMainPage> {
  late NookReelsPageController controller;

  @override
  void initState() {
    super.initState();
    if (!Get.isRegistered<NookReelsPageController>()) {
      Get.put(NookReelsPageController());
    }
    controller = Get.find<NookReelsPageController>();
  }

  @override
  void deactivate() {
    // Pause all videos when the widget is removed from the widget tree (e.g., tab switch)
    controller.pauseAllVideos();
    super.deactivate();
  }

  @override
  void dispose() {
    // Pause all videos as a safety net
    controller.pauseAllVideos();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back),
        ),
        title: Text("Videos"),
        centerTitle: true,
      ),
      body: GetBuilder<NookReelsPageController>(
        builder: (controller) {
          if (controller.isLoading) {
            return const Center(
              child: CircularProgressIndicator(strokeWidth: 3),
            );
          }

          return RefreshIndicator(
            color: Colors.white,
            backgroundColor: Colors.black,
            onRefresh: () async {
              await controller.fetchNookVideos(); // Your refresh method
            },
            child:
                controller.videoList.isEmpty
                    ? ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: [
                        Padding(
                          padding: EdgeInsets.only(top: 200.0),
                          child: NoPostFoundWidget(),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 8.0),
                          child: Center(
                            child: ElevatedButton.icon(
                              icon: Icon(Icons.add),
                              onPressed: () {
                                Get.toNamed(AppRoutes.socialFeedsUploadPage);
                              },
                              style: TextButton.styleFrom(
                                backgroundColor: ColorConstant.nookBlue,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                              label: Text("Post"),
                            ),
                          ),
                        ),
                      ],
                    )
                    : PageView.builder(
                      controller: controller.pageController,
                      scrollDirection: Axis.vertical,
                      itemCount: controller.videoList.length,
                      onPageChanged: (index) {
                        controller.onPageChanged(index);
                        if (index == controller.videoList.length - 1) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('No more videos'),
                              behavior: SnackBarBehavior.floating,
                              duration: Duration(seconds: 2),
                            ),
                          );
                        }
                      },
                      physics: const AlwaysScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final videoController = controller.controllers[index];
                        final video = controller.videoList[index];
                        final isLiked = controller.postLikes[video.id] ?? false;
                        final likeCount = controller.likeCounts[video.id] ?? 0;

                        return GestureDetector(
                          onTap: () => controller.onVideoTap(videoController),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              videoController.value.isInitialized
                                  ? FittedBox(
                                    fit: BoxFit.cover,
                                    child: SizedBox(
                                      width: videoController.value.size.width,
                                      height: videoController.value.size.height,
                                      child: VideoPlayer(videoController),
                                    ),
                                  )
                                  : Container(color: Colors.black),
                              if (!videoController.value.isInitialized)
                                const Center(
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2.5,
                                  ),
                                ),
                              Positioned(
                                left: 16,
                                bottom: 24,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        CircleAvatar(
                                          backgroundImage:
                                              CachedNetworkImageProvider(
                                                video.userImage,
                                              ),
                                          radius: 20,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Text(
                                            video.username,
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      video.content,
                                      maxLines: 1,
                                      overflow: TextOverflow.clip,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Positioned(
                                right: 16,
                                bottom: 100,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    IconButton(
                                      onPressed:
                                          () => controller.toggleLike(video),
                                      icon: Icon(
                                        isLiked
                                            ? Icons.favorite
                                            : Icons.favorite_border,
                                        color: Colors.white,
                                        size: 30,
                                      ),
                                    ),
                                    Text(
                                      likeCount.toString(),
                                      style: const TextStyle(
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    IconButton(
                                      onPressed: () {
                                        controller.fetchComments(video.id);
                                        commentBottomSheet(
                                          context,
                                          video,
                                          controller,
                                        );
                                      },
                                      icon: const Icon(
                                        Icons.chat_bubble_outline,
                                        color: Colors.white,
                                        size: 28,
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    IconButton(
                                      onPressed: () {},
                                      icon: const Icon(
                                        Icons.share,
                                        color: Colors.white,
                                        size: 28,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
          );
        },
      ),
    );
  }

  Future<dynamic> commentBottomSheet(
    BuildContext context,
    SocialFeedsPostModel video,
    NookReelsPageController controller,
  ) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.black87,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return Padding(
          padding: MediaQuery.of(context).viewInsets,
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 0.5,
            child: Column(
              children: [
                const SizedBox(height: 12),
                const Text(
                  'Comments',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Divider(color: Colors.white38),

                // 🗨️ Comments List
                Expanded(
                  child: GetBuilder<NookReelsPageController>(
                    builder: (controller) {
                      final comments = controller.commentsMap[video.id] ?? [];

                      if (comments.isEmpty) {
                        return const Center(
                          child: Text(
                            'No comments yet',
                            style: TextStyle(color: Colors.white70),
                          ),
                        );
                      }

                      return ListView.builder(
                        itemCount: comments.length,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        itemBuilder: (context, index) {
                          final comment = comments[index];
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CircleAvatar(
                                  backgroundImage: CachedNetworkImageProvider(
                                    comment.userImage,
                                  ),
                                  radius: 18,
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        comment.username,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        comment.text,
                                        style: const TextStyle(
                                          color: Colors.white70,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),

                // ✏️ Comment Input Field
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 60,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: controller.commentTextController,
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            hintText: "Write a comment...",
                            hintStyle: const TextStyle(color: Colors.white54),
                            filled: true,
                            fillColor: Colors.white10,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 14,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        icon: const Icon(Icons.send, color: Colors.white),
                        onPressed:
                            controller.isSendingComment
                                ? null
                                : () {
                                  final UserProfileModel user =
                                      Get.find<UserProfileController>()
                                          .userProfile
                                          .value!;

                                  controller.addComment(
                                    user.userUID!,
                                    "${user.firstName} ${user.lastName}",
                                    user.userImageURL ?? '',
                                    video, // 👈 Pass current post model
                                  );
                                  FocusScope.of(context).unfocus();
                                },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
