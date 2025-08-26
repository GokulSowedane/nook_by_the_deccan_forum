import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerNetworkImage extends StatefulWidget {
  final String imageUrl;
  const ShimmerNetworkImage({super.key, required this.imageUrl});

  @override
  State<ShimmerNetworkImage> createState() => ShimmerNetworkImageState();
}

class ShimmerNetworkImageState extends State<ShimmerNetworkImage> {
  bool _isLoaded = false;
  bool _hasError = false;

  @override
  Widget build(BuildContext context) {
    if (_hasError) {
      return Image.asset(
        'assets/pumpkin_image.png',
        height: 230,
        width: double.infinity,
        fit: BoxFit.cover,
      );
    }
    return Stack(
      children: [
        if (!_isLoaded)
          Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              height: 230,
              width: double.infinity,
              color: Colors.white,
            ),
          ),
        Image.network(
          widget.imageUrl,
          height: 230,
          width: double.infinity,
          fit: BoxFit.cover,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) {
              if (!_isLoaded) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (mounted) setState(() => _isLoaded = true);
                });
              }
              return child;
            } else {
              return const SizedBox.shrink();
            }
          },
          errorBuilder: (_, __, ___) {
            if (!_hasError) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (mounted) setState(() => _hasError = true);
              });
            }
            return const SizedBox.shrink();
          },
        ),
      ],
    );
  }
}
