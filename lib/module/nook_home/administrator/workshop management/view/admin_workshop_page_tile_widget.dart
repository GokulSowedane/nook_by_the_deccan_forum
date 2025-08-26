// ignore: must_be_immutable
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:nook_by_the_deccan_forum/data/models/workshop/workshop_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/workshop%20management/view/admin_workshop_preview_page.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../../core/constants/colors.dart';

// ignore: must_be_immutable
class AdminWorkshopPageTileWidget extends StatefulWidget {
  List<WorkshopModel> workshopModel;
  AdminWorkshopPageTileWidget({super.key, required this.workshopModel});

  @override
  State<AdminWorkshopPageTileWidget> createState() =>
      _AdminWorkshopPageTileWidgetState();
}

class _AdminWorkshopPageTileWidgetState
    extends State<AdminWorkshopPageTileWidget> {
  String formatWorkshopDate(DateTime workshopDate) {
    final DateFormat formatter = DateFormat(
      'd MMMM h a',
    ); // e.g., 30 June 10 AM
    return formatter.format(workshopDate);
  }

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: widget.workshopModel.length,
      separatorBuilder: (context, index) => SizedBox(height: 20),
      itemBuilder:
          (context, index) => InkWell(
            onTap: () {
              Get.to(
                () => AdminWorkshopPreviewPage(
                  model: widget.workshopModel[index],
                ),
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
                              widget
                                      .workshopModel[index]
                                      .workshopImageUrl
                                      .isNotEmpty
                                  ? _ShimmerNetworkImage(
                                    imageUrl:
                                        widget
                                            .workshopModel[index]
                                            .workshopImageUrl,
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
                                "${widget.workshopModel[index].workshopDate.day} \n ${DateFormat('MMMM').format(widget.workshopModel[index].workshopDate)}",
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
                            widget.workshopModel[index].workshopName,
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
                            '${widget.workshopModel[index].participantList.length} Attendees',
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
                              formatWorkshopDate(
                                widget.workshopModel[index].workshopDate,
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
                              widget.workshopModel[index].workshopLocation,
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
