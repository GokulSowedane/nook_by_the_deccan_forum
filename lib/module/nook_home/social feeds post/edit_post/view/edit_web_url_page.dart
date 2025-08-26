import 'package:any_link_preview/any_link_preview.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/data/models/nook_home/socal_feeds_post_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/social%20feeds%20post/create_post/controller/web_url_post_controller.dart';

// ignore: must_be_immutable
class EditWebUrlPostPage extends StatefulWidget {
  SocialFeedsPostModel socialFeedsPostModel;
  EditWebUrlPostPage({super.key, required this.socialFeedsPostModel});

  @override
  State<EditWebUrlPostPage> createState() => _EditWebUrlPostPageState();
}

class _EditWebUrlPostPageState extends State<EditWebUrlPostPage> {
  late TextEditingController webUrlController;
  final WebUrlPostController controller = Get.put(WebUrlPostController());

  String? websiteUrl;

  bool _isValidUrl(String url) {
    final uri = Uri.tryParse(url);
    return uri != null && (uri.isScheme("http") || uri.isScheme("https"));
  }

  void checkWebsiteUrl(String url) {
    if (_isValidUrl(url)) {
      setState(() => websiteUrl = url);
    } else {
      setState(() => websiteUrl = null);
    }
  }

  @override
  void initState() {
    webUrlController = TextEditingController(
      text: widget.socialFeedsPostModel.mediaUrl,
    );
    checkWebsiteUrl(widget.socialFeedsPostModel.mediaUrl!);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Edit post"), centerTitle: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              TextFormField(
                onChanged: checkWebsiteUrl,
                controller: webUrlController,
                maxLines: 5,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.next,
                validator: (value) {
                  if (value == null || value.isEmpty) {}
                  return null;
                },
                decoration: InputDecoration(
                  hintText: "Share youtube web url",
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
              if (websiteUrl != null)
                AnyLinkPreview(
                  previewHeight: 260, // ⬅️ Custom height
                  link: websiteUrl!,
                  displayDirection: UIDirection.uiDirectionHorizontal,
                  showMultimedia: true,
                  errorBody: 'Could not fetch preview',
                  errorTitle: 'Invalid URL',
                )
              else
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.3,
                  width: MediaQuery.of(context).size.width * 0.7,
                  child: Center(
                    child: const Text(
                      "Enter a valid website URL to show preview",
                    ),
                  ),
                ),
              SizedBox(height: 100),
              websiteUrl == null
                  ? SizedBox(height: 50)
                  : ElevatedButton.icon(
                    icon: Icon(Icons.upload),
                    onPressed: () async {
                      await controller.updateWebUrlPost(
                        widget.socialFeedsPostModel,
                        webUrlController.text,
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
