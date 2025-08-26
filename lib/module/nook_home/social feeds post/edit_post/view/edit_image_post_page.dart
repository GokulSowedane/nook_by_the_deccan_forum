import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/data/models/nook_home/socal_feeds_post_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/social%20feeds%20post/create_post/controller/image_post_controller.dart';

// ignore: must_be_immutable
class EditImagePostPage extends StatefulWidget {
  SocialFeedsPostModel postModel;
  EditImagePostPage({super.key, required this.postModel});

  @override
  State<EditImagePostPage> createState() => _EditImagePostPageState();
}

class _EditImagePostPageState extends State<EditImagePostPage> {
  late TextEditingController textController;
  ImagePostController controller = Get.put(ImagePostController());

  @override
  void initState() {
    textController = TextEditingController(text: widget.postModel.content);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Edit post"), centerTitle: true),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20),
            DottedBorder(
              options: RectDottedBorderOptions(
                color: Colors.grey,
                strokeWidth: 1,
                dashPattern: const [7, 7],

                padding: const EdgeInsets.all(6),
              ),

              child: ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(12)),
                child:
                    widget.postModel.mediaUrl == null
                        ? Container(
                          height: MediaQuery.of(context).size.height * 0.4,
                          width: MediaQuery.of(context).size.width * 0.7,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage("assets/upload image.webp"),
                              fit: BoxFit.cover,
                              scale: 0.5,
                            ),
                          ),
                        )
                        : Container(
                          height: MediaQuery.of(context).size.height * 0.4,
                          width: MediaQuery.of(context).size.width * 0.7,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: NetworkImage(widget.postModel.mediaUrl!),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
              ),
            ),
            SizedBox(height: 50),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: TextFormField(
                controller: textController,
                maxLines: 4,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.next,
                validator: (value) {
                  if (value == null || value.isEmpty) {}
                  return null;
                },
                decoration: InputDecoration(
                  hintText: "Share your thoughts...",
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
            ),
            SizedBox(height: 50),
            ElevatedButton.icon(
              icon: Icon(Icons.upload),
              onPressed: () async {
                await controller.updateTextPost(
                  context,
                  widget.postModel.id,
                  textController,
                );
              },
              style: TextButton.styleFrom(
                backgroundColor: ColorConstant.nookBlue,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              label: Text("Update post"),
            ),
          ],
        ),
      ),
    );
  }
}
