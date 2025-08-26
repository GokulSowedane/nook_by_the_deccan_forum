// ==================================
// 6. View: upload_feed_page.dart
// ==================================
import 'package:flutter/material.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/social%20feeds%20post/create_post/view/create_image_post_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/social%20feeds%20post/create_post/view/create_new_poll_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/social%20feeds%20post/create_post/view/create_text_post_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/social%20feeds%20post/create_post/view/create_web_url_post_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/social%20feeds%20post/create_post/view/create_youtube_post_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/social%20feeds%20post/create_post/view/upload_video_page.dart';

enum PostType { image, youtube, web, video, poll, text }

class SocialFeedsUploadPage extends StatefulWidget {
  const SocialFeedsUploadPage({super.key});

  @override
  State<SocialFeedsUploadPage> createState() => _SocialFeedsUploadPageState();
}

class _SocialFeedsUploadPageState extends State<SocialFeedsUploadPage> {
  PostType selectedType = PostType.text;

  Widget buildForm() {
    switch (selectedType) {
      case PostType.image:
        return CreateImagePostPage();
      case PostType.youtube:
        return CreateYoutubePostPage();
      case PostType.web:
        return CreateWebUrlPostPage();
      case PostType.video:
        return UploadVideoPage();
      case PostType.poll:
        return CreateNewPollPage();
      case PostType.text:
        return CreateTextPostPage();
    }
  }

  Widget buildBottomFloatingSelector() {
    return SafeArea(
      bottom: true,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(blurRadius: 10, color: Colors.black12)],
          borderRadius: BorderRadius.circular(25),
        ),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children:
                PostType.values.map((type) {
                  return GestureDetector(
                    onTap: () => setState(() => selectedType = type),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 8,
                      ),
                      child: FittedBox(
                        child: Text(
                          type.name.toUpperCase(),
                          style: TextStyle(
                            color:
                                selectedType == type
                                    ? Colors.blue
                                    : Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Create Post")),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              16,
              16,
              16,
              120,
            ), // Give more space at bottom
            child: SingleChildScrollView(child: buildForm()),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: buildBottomFloatingSelector(),
          ),
        ],
      ),
    );
  }
}
