// ignore: must_be_immutable
import 'package:flutter/material.dart';
import 'package:flutter_link_previewer/flutter_link_previewer.dart';

// ignore: must_be_immutable
class WebPreviewWidget extends StatefulWidget {
  String url;
  WebPreviewWidget({super.key, required this.url});

  @override
  State<WebPreviewWidget> createState() => _WebPreviewWidgetState();
}

class _WebPreviewWidgetState extends State<WebPreviewWidget> {
  var linkData;

  @override
  void dispose() {
    // Clean up any resources if needed
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: LinkPreview(
        enableAnimation: true,
        previewData: linkData,
        text: widget.url,
        width: MediaQuery.of(context).size.width,
        onPreviewDataFetched: (value) {
          if (mounted) {
            setState(() {
              linkData = value;
            });
          }
        },
      ),
    );
  }
}
