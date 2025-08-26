import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/module/chat/view/existing_chat_listing_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/nook_data_home_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/social_feeds_post_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/widgets/banned_user_scaffold.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/widgets/post_card_widget.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/widgets/user_banned_card.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/widgets/user_warning_card.dart';
import 'package:nook_by_the_deccan_forum/module/social%20media%20admin/social_media_admin_home/view/social_media_managaement_main_page.dart';

import '../widgets/add_new_feeds_widget.dart';

class NookHomePage extends StatefulWidget {
  const NookHomePage({super.key});

  @override
  State<NookHomePage> createState() => _NookHomePageState();
}

class _NookHomePageState extends State<NookHomePage> {
  late SocialFeedsPostController controller;
  late NookDataHomeController nook;
  bool _isDisposing = false;

  @override
  void initState() {
    super.initState();
    controller = Get.find<SocialFeedsPostController>();
    nook = Get.find<NookDataHomeController>();
  }

  @override
  void dispose() {
    _isDisposing = true;
    // Force garbage collection to clean up WebView instances
    // This helps prevent WebView crashes when navigating back
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Trigger a rebuild to ensure all widgets are properly disposed
      if (mounted) {
        setState(() {});
      }
    });
    super.dispose();
  }

  void _handleBackNavigation() {
    _isDisposing = true;
    // Ensure proper cleanup before navigating back
    // This helps prevent WebView crashes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Force cleanup of controller resources
      controller.forceCleanup();
      // Force a small delay to ensure all WebView instances are disposed
      Future.delayed(const Duration(milliseconds: 100), () {
        Get.back();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    // Initialize posts if not already loaded
    if (controller.posts.isEmpty) {
      controller.fetchPosts();
    }
    final userUID = FirebaseAuth.instance.currentUser!.uid;

    return Obx(() {
      // Check if user is banned and show banned scaffold
      if (nook.isUserBanned.value && nook.nookModel.value != null) {
        return BannedUserScaffold(nookName: nook.nookModel.value!.nookName);
      }

      return Scaffold(
        body: WillPopScope(
          onWillPop: () async {
            _isDisposing = true;
            // Force cleanup of WebView instances before navigating back
            // This helps prevent WebView crashes
            WidgetsBinding.instance.addPostFrameCallback((_) {
              // Force a small delay to ensure all WebView instances are disposed
              Future.delayed(const Duration(milliseconds: 50), () {
                // This will trigger the dispose method of all child widgets
                if (mounted) {
                  setState(() {});
                }
              });
            });
            return true;
          },
          child: NestedScrollView(
            headerSliverBuilder: (context, innerBoxIsScrolled) {
              return [
                SliverAppBar(
                  surfaceTintColor: Colors.white,
                  backgroundColor: Colors.white,
                  leading: IconButton(
                    onPressed: _handleBackNavigation,
                    icon: const Icon(Icons.arrow_back),
                  ),
                  actions: [
                    _circleIcon(HugeIcons.strokeRoundedBubbleChat, () {
                      Get.to(() => ExistingChatListingPage());
                    }),
                    _circleIcon(HugeIcons.strokeRoundedNotification01, () {}),
                    // Warning/Banned indicator for warned or banned users
                    Obx(() {
                      if (nook.isUserBanned.value) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: CircleAvatar(
                            radius: 18,
                            backgroundColor: Colors.red[800],
                            child: IconButton(
                              icon: const Icon(
                                Icons.block,
                                size: 20,
                                color: Colors.white,
                              ),
                              onPressed: () {
                                // Show banned card again
                                Get.snackbar(
                                  'Account Banned',
                                  'Your account has been banned from this community',
                                  snackPosition: SnackPosition.BOTTOM,
                                  backgroundColor: Colors.red[100],
                                  colorText: Colors.red[800],
                                );
                              },
                            ),
                          ),
                        );
                      } else if (nook.isUserWarned.value) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: CircleAvatar(
                            radius: 18,
                            backgroundColor: Colors.red,
                            child: IconButton(
                              icon: const Icon(
                                Icons.warning_amber_rounded,
                                size: 20,
                                color: Colors.white,
                              ),
                              onPressed: () {
                                // Show warning card again if dismissed
                                nook.showWarningCard.value = true;
                              },
                            ),
                          ),
                        );
                      }
                      return const SizedBox.shrink();
                    }),
                  ],
                  pinned: false,
                  floating: true,
                  snap: true,
                  expandedHeight: 230,
                  flexibleSpace: FlexibleSpaceBar(
                    background: Obx(() {
                      if (nook.isLoading.value ||
                          nook.nookModel.value == null) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      final model = nook.nookModel.value!;
                      final profileImage = model.nookProfileImage;

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 100),
                          Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: CircleAvatar(
                                  radius: 50,
                                  backgroundColor: Colors.grey[200],
                                  child:
                                      profileImage.isNotEmpty
                                          ? ClipOval(
                                            child: CachedNetworkImage(
                                              imageUrl: profileImage,
                                              width: 90,
                                              height: 90,
                                              fit: BoxFit.cover,
                                              placeholder:
                                                  (
                                                    context,
                                                    url,
                                                  ) => const SizedBox(
                                                    width: 30,
                                                    height: 30,
                                                    child:
                                                        CircularProgressIndicator(
                                                          strokeWidth: 2,
                                                        ),
                                                  ),
                                              errorWidget:
                                                  (context, url, error) =>
                                                      const Icon(
                                                        Icons.error,
                                                        size: 30,
                                                      ),
                                            ),
                                          )
                                          : const Icon(
                                            Icons.person,
                                            size: 50,
                                            color: Colors.grey,
                                          ),
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.45,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      model.nookName,
                                      style: const TextStyle(fontSize: 20),
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                    ),
                                    if (model.createdBy == userUID &&
                                        model.manager.contains(userUID) &&
                                        model.users.contains(userUID))
                                      const Text("Admin"),
                                    if (model.users.contains(userUID) &&
                                        model.manager.contains(userUID) &&
                                        model.createdBy != userUID)
                                      const Text("Manager"),
                                    if (model.users.contains(userUID) &&
                                        !model.manager.contains(userUID) &&
                                        model.createdBy != userUID)
                                      const Text("User"),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Padding(
                                padding: EdgeInsets.only(left: 8.0),
                                child: Text(
                                  "${model.users.length} user(s)",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),
                              ),
                              if (model.createdBy == userUID)
                                Padding(
                                  padding: const EdgeInsets.only(left: 8.0),
                                  child: ElevatedButton.icon(
                                    style: TextButton.styleFrom(
                                      backgroundColor: ColorConstant.nookBlue,
                                      foregroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                    ),
                                    icon: const Icon(
                                      Icons.admin_panel_settings,
                                    ),
                                    onPressed: () async {
                                      Get.to(
                                        SocialMediaManagaementMainPage(
                                          nookID: nook.nookModel.value!.docID,
                                        ),
                                      );
                                    },
                                    label: const Text("Manage"),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      );
                    }),
                  ),
                ),
              ];
            },
            body: Column(
              children: [
                // Warning/Banned Card - Show if user is warned or banned
                Obx(() {
                  if (nook.nookModel.value != null) {
                    // Show banned card if user is banned
                    if (nook.isUserBanned.value) {
                      return UserBannedCard(
                        nookName: nook.nookModel.value!.nookName,
                      );
                    }
                    // Show warning card if user is warned
                    if (nook.showWarningCard.value && nook.isUserWarned.value) {
                      return UserWarningCard(
                        nookName: nook.nookModel.value!.nookName,
                        onDismiss: () => nook.dismissWarningCard(),
                      );
                    }
                  }
                  return const SizedBox.shrink();
                }),
                SizedBox(height: 30),
                AddNewFeedWidget(sizeW: MediaQuery.of(context).size.width),
                Expanded(
                  child: Obx(() {
                    if (controller.isDataLoading.value) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    return RefreshIndicator(
                      onRefresh: () async => controller.reloadPosts(),
                      child:
                          controller.posts.isEmpty || _isDisposing
                              ? const Padding(
                                padding: EdgeInsets.only(top: 50.0),
                                child: NoPostFoundWidget(),
                              )
                              : ListView.builder(
                                physics: const AlwaysScrollableScrollPhysics(),
                                itemCount: controller.posts.length,
                                itemBuilder:
                                    (_, i) =>
                                        PostCard(post: controller.posts[i]),
                              ),
                    );
                  }),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget _circleIcon(IconData icon, VoidCallback onPressed) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: CircleAvatar(
        radius: 18,
        backgroundColor: ColorConstant.nookBlue,
        child: IconButton(
          icon: Icon(icon, size: 20, color: Colors.white),
          onPressed: onPressed,
        ),
      ),
    );
  }
}

class NoPostFoundWidget extends StatelessWidget {
  const NoPostFoundWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Center(
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              SingleCardWidgetForNoComment(),
              Positioned(
                left: 90,
                top: 45,
                child: SingleCardWidgetForNoComment(),
              ),
            ],
          ),
        ),
        SizedBox(height: 70),
        Text(
          "No post yet",
          // location.toString(),
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        Text(
          "You can share your thoughts...",
          // location.toString(),
          style: TextStyle(fontSize: 16),
        ),
      ],
    );
  }
}

class SingleCardWidgetForNoComment extends StatelessWidget {
  const SingleCardWidgetForNoComment({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        height: 80,
        width: MediaQuery.of(context).size.width * 0.7,
        child: Card(
          elevation: 35,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.0),
          ),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: ColorConstant.nookBlue,
                  ),
                  child: Center(
                    child: Container(
                      height: 35,
                      width: 35,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: Colors.white,
                      ),
                      child: Center(
                        child: Container(
                          height: 30,
                          width: 30,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            color: Colors.grey.withOpacity(0.5),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 10,
                    width: MediaQuery.of(context).size.width * 0.5,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: Colors.grey.withOpacity(0.4),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    height: 10,
                    width: MediaQuery.of(context).size.width * 0.4,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: Colors.grey.withOpacity(0.4),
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
