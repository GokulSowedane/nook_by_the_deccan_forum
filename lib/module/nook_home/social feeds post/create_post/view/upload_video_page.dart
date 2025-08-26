// views/upload_video_page.dart
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/social%20feeds%20post/create_post/controller/upload_video_controller.dart';
import 'package:video_player/video_player.dart';

class UploadVideoPage extends StatelessWidget {
  const UploadVideoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<UploadVideoController>(
      init: UploadVideoController(),
      builder: (controller) {
        return SingleChildScrollView(
          child: Column(
            children: [
              _buildVideoPreview(controller),
              if (controller.isControlsVisible.value &&
                  controller.isVideoSelected.value)
                _buildVideoControls(controller),

              if (!controller.isVideoSelected.value)
                _buildSelectVideoButton(controller, context),
              _buildTitleField(controller),

              if (controller.isVideoSelected.value)
                _buildUploadButton(controller, context),
            ],
          ),
        );
      },
    );
  }

  Widget _buildVideoPreview(UploadVideoController controller) {
    return Center(
      child: DottedBorder(
        options: RectDottedBorderOptions(
          color: Colors.grey,
          strokeWidth: 1,
          dashPattern: const [7, 7],

          padding: const EdgeInsets.all(6),
        ),

        child: ClipRRect(
          borderRadius: const BorderRadius.all(Radius.circular(12)),
          child:
              controller.videoPlayerController.value != null &&
                      controller
                          .videoPlayerController
                          .value!
                          .value
                          .isInitialized
                  ? SizedBox(
                    height: MediaQuery.of(Get.context!).size.height * 0.3,
                    width: MediaQuery.of(Get.context!).size.width * 0.4,
                    child: AspectRatio(
                      aspectRatio:
                          controller
                              .videoPlayerController
                              .value!
                              .value
                              .aspectRatio,
                      child: GestureDetector(
                        onTap: controller.toggleControlsVisibility,
                        child: VideoPlayer(
                          controller.videoPlayerController.value!,
                        ),
                      ),
                    ),
                  )
                  : SizedBox(
                    height: MediaQuery.of(Get.context!).size.height * 0.3,
                    width: MediaQuery.of(Get.context!).size.width * 0.4,
                    child: const Icon(
                      Icons.video_collection_outlined,
                      size: 60,
                    ),
                  ),
        ),
      ),
    );
  }

  Widget _buildVideoControls(UploadVideoController controller) {
    return GestureDetector(
      onTap: controller.toggleControlsVisibility,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          VideoProgressIndicator(
            controller.videoPlayerController.value!,
            allowScrubbing: true,
            colors: const VideoProgressColors(
              playedColor: Colors.red,
              bufferedColor: Colors.white,
            ),
          ),
          IconButton(
            icon: Icon(
              controller.videoPlayerController.value!.value.isPlaying
                  ? Icons.pause
                  : Icons.play_arrow,
              color: Colors.black,
              size: 50,
            ),
            onPressed: controller.togglePlayPause,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.replay_10, color: Colors.black),
                onPressed: controller.seekBackward,
              ),
              IconButton(
                icon: Icon(
                  controller.isMuted.value ? Icons.volume_off : Icons.volume_up,
                  color: Colors.black,
                ),
                onPressed: controller.toggleMute,
              ),
              IconButton(
                icon: const Icon(Icons.forward_10, color: Colors.black),
                onPressed: controller.seekForward,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSelectVideoButton(
    UploadVideoController controller,
    BuildContext context,
  ) {
    return Center(
      child: ElevatedButton.icon(
        label: const Text("Select video"),
        icon: const Icon(Icons.video_call),
        onPressed: () {
          controller.pickVideo(context);
        },
        style: TextButton.styleFrom(
          backgroundColor: ColorConstant.nookBlue,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
      ),
    );
  }

  Widget _buildTitleField(UploadVideoController controller) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Form(
            key: controller.formKey,
            child: TextFormField(
              maxLines: 5,
              controller: controller.textEditingController,
              keyboardType: TextInputType.text,
              textInputAction: TextInputAction.next,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Please provide a valid title";
                }
                return null;
              },
              decoration: InputDecoration(
                hintText: "Please provide a title to the video...",
                filled: true,
                fillColor: controller.selectedColor.value,
                errorBorder: OutlineInputBorder(
                  borderSide: const BorderSide(width: 2, color: Colors.red),
                  borderRadius: BorderRadius.circular(10.0),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(
                    width: 3,
                    color: Color(0xFFf4f4f4),
                  ),
                  borderRadius: BorderRadius.circular(10.0),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(
                    width: 3,
                    color: Color(0xFFf4f4f4),
                  ),
                  borderRadius: BorderRadius.circular(10.0),
                ),
                border: OutlineInputBorder(
                  borderSide: const BorderSide(
                    width: 3,
                    color: Color(0xFFf4f4f4),
                  ),
                  borderRadius: BorderRadius.circular(10.0),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUploadButton(UploadVideoController controller, context) {
    return Center(
      child: ElevatedButton.icon(
        label: const Text("Upload"),
        icon: const Icon(Icons.upload),
        onPressed: () {
          if (controller.videoFile.value != null &&
              controller.formKey.currentState!.validate()) {
            controller.uploadVideoMainFunction(
              controller.videoFile.value!,
              context,
            );
          }
        },
        style: TextButton.styleFrom(
          backgroundColor: ColorConstant.nookBlue,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
      ),
    );
  }
}
