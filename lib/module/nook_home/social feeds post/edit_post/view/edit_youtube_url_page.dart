import 'dart:developer' as developer;

import 'package:flutter/material.dart';
import 'package:get/instance_manager.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/data/models/nook_home/socal_feeds_post_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/social%20feeds%20post/create_post/controller/youtube_post_controller.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

// ignore: must_be_immutable
class EditYoutubePostPage extends StatefulWidget {
  SocialFeedsPostModel socialFeedsPostModel;
  EditYoutubePostPage({super.key, required this.socialFeedsPostModel});

  @override
  State<EditYoutubePostPage> createState() => _EditYoutubePostPageState();
}

class _EditYoutubePostPageState extends State<EditYoutubePostPage> {
  YoutubePostController controller = Get.put(YoutubePostController());
  late TextEditingController textEditingController;

  String? youtubeThumbnail;

  void checkYoutubeLink(String url) {
    try {
      final videoId = YoutubePlayer.convertUrlToId(url);
      if (videoId != null) {
        setState(() {
          youtubeThumbnail = 'https://img.youtube.com/vi/$videoId/0.jpg';
        });
      } else {
        setState(() {
          youtubeThumbnail = null;
        });
      }
    } catch (e) {
      developer.log('Error checking YouTube link: $e');
      setState(() {
        youtubeThumbnail = null;
      });
    }
  }

  @override
  void initState() {
    textEditingController = TextEditingController(
      text: widget.socialFeedsPostModel.mediaUrl,
    );
    checkYoutubeLink(widget.socialFeedsPostModel.mediaUrl!);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Edit post"), centerTitle: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              TextFormField(
                onChanged: (value) {
                  checkYoutubeLink(value);
                },

                controller: textEditingController,
                maxLines: 5,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.next,
                validator: (value) {
                  if (value == null || value.isEmpty) {}
                  return null;
                },
                decoration: InputDecoration(
                  hintText: "Share youtube video url",
                  filled: true,
                  fillColor: Colors.white,
                  errorBorder: OutlineInputBorder(
                    borderSide: BorderSide(width: 3, color: Colors.blue),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(width: 3, color: Color(0xFFf4f4f4)),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(width: 3, color: Color(0xFFf4f4f4)),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(width: 3, color: Color(0xFFf4f4f4)),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
              ),
              SizedBox(height: 30),
              if (youtubeThumbnail != null)
                Stack(
                  alignment: Alignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        youtubeThumbnail!,
                        height: 300, // ⬅️ Increased height
                        width: double.infinity, // Full width
                        fit: BoxFit.cover,
                      ),
                    ),
                    const Icon(
                      Icons.play_circle_fill,
                      size: 80,
                      color: Colors.white,
                    ), // ⬅️ Bigger play icon
                  ],
                )
              else
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.3,
                  width: MediaQuery.of(context).size.width * 0.7,
                  child: Center(
                    child: const Text(
                      "Paste a valid YouTube link to preview thumbnail",
                    ),
                  ),
                ),
              SizedBox(height: 100),
              youtubeThumbnail == null
                  ? SizedBox(height: 50)
                  : ElevatedButton.icon(
                    icon: Icon(Icons.upload),
                    onPressed: () async {
                      await controller.updateYoutubePost(
                        widget.socialFeedsPostModel,
                        textEditingController.text,
                        context,
                      );
                    },
                    style: TextButton.styleFrom(
                      backgroundColor: ColorConstant.nookBlue,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    label: Text("Upload"),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}
