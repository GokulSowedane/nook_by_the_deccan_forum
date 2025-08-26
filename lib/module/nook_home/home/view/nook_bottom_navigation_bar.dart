// Main Page with Bottom Navigation
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/nook_bottom_navigation_bar_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/social_feeds_post_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/view/nook_home_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/news/controller/nook_news_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/news/view/nook_news_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/community_home/controller/nook_community_home_page_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/community_home/view/nook_community_home_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/reels/controller/nook_reels_page_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/reels/view/nook_reels_main_page.dart';

import '../../peoples/view/nook_people_list_main_page.dart';

class NookBottomNavigationBar extends StatelessWidget {
  NookBottomNavigationBar({super.key});
  final NookBottomNavigationBarController navigationController = Get.put(
    NookBottomNavigationBarController(),
  );

  final List<Widget> pages = [
    () {
      Get.lazyPut(() => SocialFeedsPostController());
      return NookHomePage();
    }(),
    () {
      Get.lazyPut(() => NookReelsPageController());
      return const NookReelsMainPage();
    }(),
    () {
      Get.lazyPut(() => NookCommunityHomePageController());
      return NookCommunityHomePage();
    }(),
    () {
      Get.lazyPut(() => NookNewsController());
      return NookNewsPage();
    }(),
    NookPeopleListMainPage(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => pages[navigationController.selectedIndex.value]),
      bottomNavigationBar: Obx(
        () => Container(
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                spreadRadius: 1,
                blurRadius: 10,
                offset: Offset(0, -2),
              ),
            ],
          ),
          child: BottomNavigationBar(
            currentIndex: navigationController.selectedIndex.value,

            onTap: (int index) {
              final currentIndex = navigationController.selectedIndex.value;

              // ✅ If leaving the Reels tab (index 1)
              if (currentIndex == 1 && index != 1) {
                if (Get.isRegistered<NookReelsPageController>()) {
                  Get.find<NookReelsPageController>().pauseAllVideos();
                }
              }

              navigationController.changeTabIndex(index);
            },
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.white,
            selectedItemColor: ColorConstant.nookBlue,
            unselectedItemColor: Colors.grey,
            elevation: 0,
            selectedLabelStyle: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
            unselectedLabelStyle: TextStyle(
              fontWeight: FontWeight.w400,
              fontSize: 12,
            ),
            items: [
              BottomNavigationBarItem(
                icon: _buildNavIcon(Icons.home_outlined, 0),
                activeIcon: _buildActiveNavIcon(Icons.home, 0),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: _buildNavIcon(Icons.play_circle_outline, 1),
                activeIcon: _buildActiveNavIcon(Icons.play_circle_filled, 1),
                label: 'Video',
              ),
              BottomNavigationBarItem(
                icon: _buildNavIcon(Icons.hail_outlined, 2),
                activeIcon: _buildActiveNavIcon(Icons.hail_outlined, 2),
                label: 'Nook',
              ),
              BottomNavigationBarItem(
                icon: _buildNavIcon(Icons.newspaper, 3),
                activeIcon: _buildActiveNavIcon(Icons.newspaper, 3),
                label: 'News',
              ),
              BottomNavigationBarItem(
                icon: _buildNavIcon(Icons.person, 4),
                activeIcon: _buildActiveNavIcon(Icons.person, 4),
                label: 'Peoples',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavIcon(IconData icon, int index) {
    return Container(
      padding: EdgeInsets.all(8),
      child: Icon(icon, size: 24, color: Colors.grey),
    );
  }

  Widget _buildActiveNavIcon(IconData icon, int index) {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.blue.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Icon(icon, size: 24, color: ColorConstant.nookBlue),
    );
  }
}
