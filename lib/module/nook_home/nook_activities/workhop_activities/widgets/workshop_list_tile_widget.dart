// ignore: must_be_immutable
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/community_home/widget/shimmer.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/workhop_activities/view/workshop_preview_page.dart';

import '../../../../../data/models/workshop/workshop_model.dart';

// ignore: must_be_immutable
class WorkshopPageTileWidget extends StatefulWidget {
  List<WorkshopModel> workshopModel;
  WorkshopPageTileWidget({super.key, required this.workshopModel});

  @override
  State<WorkshopPageTileWidget> createState() => _WorkshopPageTileWidgetState();
}

class _WorkshopPageTileWidgetState extends State<WorkshopPageTileWidget> {
  String formatWorkshopDate(DateTime eventDate) {
    final DateFormat formatter = DateFormat(
      'd MMMM h:mm a',
    ); // e.g., 30 June 10:30 AM
    return formatter.format(eventDate);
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
                () => WorkshopPreviewPage(model: widget.workshopModel[index]),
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
                                  ? ShimmerNetworkImage(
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

// ignore: must_be_immutable
