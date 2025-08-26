// pages/nook_page.dart
import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:lottie/lottie.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/core/constants/images.dart';
import 'package:nook_by_the_deccan_forum/data/models/nook/nook_model.dart';
import 'package:nook_by_the_deccan_forum/module/user/controller/user_profile_controller.dart';
import 'package:nook_by_the_deccan_forum/module/user/pages/user_profile_page.dart';
import 'package:nook_by_the_deccan_forum/module/user_home/controller/nook_change_controller.dart';
import 'package:nook_by_the_deccan_forum/module/user_home/controller/user_dashboard_controller.dart';
import 'package:nook_by_the_deccan_forum/module/user_home/widgets/all_nooks_tile_widget.dart';
import 'package:nook_by_the_deccan_forum/routes/app_routes.dart';

class UserDashbordPage extends StatelessWidget {
  const UserDashbordPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<UserDashboardController>();

    return Obx(
      () =>
          controller.ispageloadig.value
              ? Scaffold(
                body: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 10.0),
                        child: SizedBox(
                          height: 100,
                          width: 100,
                          child: Image.asset(nookLogo),
                        ),
                      ),
                    ),

                    Center(
                      child: SizedBox(
                        height: 100,
                        width: 100,
                        child: Lottie.asset(
                          'assets/loading2.json',
                          width: 100,
                          height: 100,
                          fit: BoxFit.scaleDown,
                        ),
                      ),
                    ),
                  ],
                ),
              )
              : Scaffold(
                drawer: DashboardDrawer(),
                floatingActionButton: Obx(() {
                  if (controller.tab.value == "your") {
                    return FloatingActionButton.extended(
                      onPressed:
                          () => Get.toNamed(AppRoutes.userNookCreationPage),
                      icon: const Icon(Icons.add),
                      label: const Text("Create Nook"),
                      backgroundColor: ColorConstant.nookBlue,
                      foregroundColor: Colors.white,
                    );
                  }
                  return const SizedBox.shrink(); // return a valid Widget
                }),
                floatingActionButtonLocation:
                    FloatingActionButtonLocation.centerFloat,
                appBar: AppBar(
                  title: const Text('Dashboard'),
                  centerTitle: true,
                ),
                body: Obx(() {
                  final isYourTab = controller.tab.value == 'your';
                  final nooks =
                      isYourTab ? controller.yourNooks : controller.allNooks;
                  final search = controller.searchQuery.value.toLowerCase();

                  final filtered =
                      nooks
                          .where(
                            (n) => n.nookName.toLowerCase().contains(search),
                          )
                          .toList();

                  return RefreshIndicator(
                    onRefresh: () async {
                      controller.fetchInitialNooks(); // Full refresh
                    },
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: [
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ElevatedButton(
                              onPressed: () => controller.tab.value = 'your',
                              style: ElevatedButton.styleFrom(
                                shape: const StadiumBorder(),
                                backgroundColor:
                                    controller.tab.value == 'your'
                                        ? ColorConstant.nookBlue
                                        : Colors.grey[200],
                              ),
                              child: Text(
                                'Your nooks',
                                style: TextStyle(
                                  color:
                                      controller.tab.value == 'your'
                                          ? Colors.white
                                          : Colors.black,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            ElevatedButton(
                              onPressed: () => controller.tab.value = 'all',
                              style: ElevatedButton.styleFrom(
                                shape: const StadiumBorder(),
                                backgroundColor:
                                    controller.tab.value == 'all'
                                        ? ColorConstant.nookBlue
                                        : Colors.grey[200],
                              ),
                              child: Text(
                                'All nooks',
                                style: TextStyle(
                                  color:
                                      controller.tab.value == 'all'
                                          ? Colors.white
                                          : Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: TextField(
                            decoration: const InputDecoration(
                              hintText: 'Search Nooks...',
                              prefixIcon: Icon(Icons.search),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(30),
                                ),
                              ),
                            ),
                            onChanged:
                                (value) => controller.searchQuery.value = value,
                          ),
                        ),
                        if (filtered.isEmpty)
                          const Center(
                            child: Padding(
                              padding: EdgeInsets.only(top: 50),
                              child: Text('No items found'),
                            ),
                          )
                        else
                          ...filtered.map((nook) {
                            if (isYourTab) {
                              return YourNookTile(
                                nook: nook,
                                userUID: controller.userId ?? '',
                              );
                            } else {
                              final alreadyRequested = controller.sentRequests
                                  .contains(nook.docID);
                              return AllNooksTileWidget(
                                nook: nook,
                                userUID: controller.userId ?? '',
                                alreadyRequested: alreadyRequested,
                                onJoinPressed:
                                    () => controller.sendJoinRequest(nook),
                              );
                            }
                          }),
                      ],
                    ),
                  );
                }),
              ),
    );
  }
}

// your_nook_tile.dart
class YourNookTile extends StatelessWidget {
  final NookModel nook;
  final String userUID;

  const YourNookTile({super.key, required this.nook, required this.userUID});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        final nookId = nook.docID;

        // update the selected community
        Get.find<NookChangeController>().selectCommunity(nookId);

        // pass nookId as argument to named route
        Get.toNamed(
          AppRoutes.nookBottomNavigationPage,
          arguments: {'nookId': nookId}, // ✅ this is essential
        );
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Card(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: CircleAvatar(
                          radius: 30,
                          backgroundColor: Colors.grey[200],
                          child: ClipOval(
                            child: CachedNetworkImage(
                              imageUrl: nook.nookProfileImage,
                              width: 60,
                              height: 60,
                              fit: BoxFit.cover,
                              placeholder:
                                  (context, url) => const SizedBox(
                                    width: 30,
                                    height: 30,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  ),
                              errorWidget:
                                  (context, url, error) =>
                                      const Icon(Icons.error, size: 30),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.4,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              nook.nookName,
                              style: const TextStyle(fontSize: 20),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                            Text(
                              nook.createdBy == userUID &&
                                      nook.manager.contains(userUID)
                                  ? "Admin"
                                  : nook.manager.contains(userUID)
                                  ? "Manager"
                                  : "User",
                            ),
                          ],
                        ),
                      ),
                    ],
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

class DashboardDrawer extends StatelessWidget {
  const DashboardDrawer({super.key});

  static final GoogleSignIn _googleSignIn = GoogleSignIn();
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  Future<void> signOutFromGoogle() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
    // Clear user profile data on logout
    try {
      final userProfileController = Get.find<UserProfileController>();
      userProfileController.clearUserProfile();
    } catch (e) {
      // Controller may not be found, ignore
    }
    Get.toNamed(AppRoutes.initial);
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero, // removes default padding at top
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.white),
            child: SizedBox(
              height: 50,
              width: 50,
              child: Image.asset("assets/nook_by_the_deccan_forum.png"),
            ),
          ),
          ListTile(
            leading: Icon(Icons.person),
            title: Text('User profile'),
            onTap: () {
              Get.to(() => UserProfilePage());
            },
          ),
          // ListTile(
          //   leading: Icon(Icons.settings),
          //   title: Text('Settings'),
          //   onTap: () {
          //     Navigator.pop(context);
          //     // Navigate to Settings
          //   },
          // ),
          ListTile(
            leading: Icon(Icons.logout),
            title: Text('Logout'),
            onTap: () async {
              await signOutFromGoogle();
              // ignore: use_build_context_synchronously
              Navigator.pop(context);
              // Perform logout logic
            },
          ),
        ],
      ),
    );
  }
}
