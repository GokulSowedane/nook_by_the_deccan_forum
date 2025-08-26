import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class NetworkCacheImageWidget extends StatelessWidget {
  String networkImageUrl;
  double height;
  double width;
  double radius;

  NetworkCacheImageWidget({
    super.key,
    required this.networkImageUrl,
    required this.height,
    required this.width,
    required this.radius,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: CircleAvatar(
        radius: radius,
        backgroundColor: Colors.grey[200],
        child: ClipOval(
          child: CachedNetworkImage(
            imageUrl: networkImageUrl,
            width: width,
            height: height,
            fit: BoxFit.cover,
            placeholder:
                (context, url) => const SizedBox(
                  width: 30,
                  height: 30,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
            errorWidget:
                (context, url, error) => const Icon(Icons.error, size: 30),
          ),
        ),
      ),
    );
  }
}
