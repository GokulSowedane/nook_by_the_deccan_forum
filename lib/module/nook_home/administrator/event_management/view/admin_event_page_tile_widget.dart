// ignore: must_be_immutable
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/event_management/view/admin_event_preview_page.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../../core/constants/colors.dart';
import '../../../../../data/models/event/event_model.dart';

// ignore: must_be_immutable
class AdminEventPageTileWidget extends StatefulWidget {
  List<EventModel> eventModel;
  AdminEventPageTileWidget({super.key, required this.eventModel});

  @override
  State<AdminEventPageTileWidget> createState() =>
      _AdminEventPageTileWidgetState();
}

class _AdminEventPageTileWidgetState extends State<AdminEventPageTileWidget> {
  String formatEventDate(DateTime eventDate) {
    final DateFormat formatter = DateFormat(
      'd MMMM h a',
    ); // e.g., 30 June 10 AM
    return formatter.format(eventDate);
  }

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: widget.eventModel.length,
      separatorBuilder: (context, index) => SizedBox(height: 20),
      itemBuilder:
          (context, index) => InkWell(
            onTap: () {
              Get.to(
                () => AdminEventPreviewPage(model: widget.eventModel[index]),
              );
            },
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                width: 160,
                height: 370,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade300,
                      blurRadius: 6,
                      spreadRadius: 2,
                      offset: Offset(2, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child:
                              widget.eventModel[index].eventImageUrl.isNotEmpty
                                  ? _ShimmerNetworkImage(
                                    imageUrl:
                                        widget.eventModel[index].eventImageUrl,
                                  )
                                  : Image.asset(
                                    'assets/pumpkin_image.png',
                                    height: 230,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                        ),
                        Positioned(
                          child: Container(
                            height: 60,
                            width: 90,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: ColorConstant.nookBlue,
                            ),
                            child: Center(
                              child: Text(
                                "${widget.eventModel[index].eventDate.day} \n ${DateFormat('MMMM').format(widget.eventModel[index].eventDate)}",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            widget.eventModel[index].eventName,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                      child: Row(
                        children: [
                          const Icon(Icons.people, size: 20),
                          const SizedBox(width: 4),
                          Text(
                            '${widget.eventModel[index].participantList.length} Attendees',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                      child: Row(
                        children: [
                          Icon(Icons.access_alarms_rounded, size: 20),
                          Padding(
                            padding: const EdgeInsets.only(left: 8.0),
                            child: Text(
                              formatEventDate(
                                widget.eventModel[index].eventDate,
                              ),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                      child: Row(
                        children: [
                          Icon(Icons.pin_drop_rounded, size: 20),
                          Padding(
                            padding: const EdgeInsets.only(left: 8.0),
                            child: Text(
                              widget.eventModel[index].eventLocation,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
    );
  }
}

class _ShimmerNetworkImage extends StatefulWidget {
  final String imageUrl;
  const _ShimmerNetworkImage({required this.imageUrl});

  @override
  State<_ShimmerNetworkImage> createState() => _ShimmerNetworkImageState();
}

class _ShimmerNetworkImageState extends State<_ShimmerNetworkImage> {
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
