import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/data/models/workshop/workshop_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/workhop_activities/view/workshop_participate_page.dart';
import 'package:nook_by_the_deccan_forum/module/user/controller/user_profile_controller.dart';

// ignore: must_be_immutable
class WorkshopPreviewPage extends StatefulWidget {
  WorkshopModel model;
  WorkshopPreviewPage({super.key, required this.model});

  @override
  State<WorkshopPreviewPage> createState() => _WorkshopPreviewPageState();
}

class _WorkshopPreviewPageState extends State<WorkshopPreviewPage> {
  final List<Marker> _marker = <Marker>[];

  final Completer<GoogleMapController> mapController = Completer();

  // Add UserProfileController for current user
  final UserProfileController _userProfileController =
      Get.find<UserProfileController>();

  addLocationToMap() async {
    // print("user location found");
    _marker.add(
      Marker(
        markerId: const MarkerId("1"),
        position: LatLng(
          widget.model.workshopLocationLatitude,
          widget.model.workshopLocationLongitude,
        ),
        infoWindow: InfoWindow(title: "Google map"),
      ),
    );
    CameraPosition cameraPosition = CameraPosition(
      target: LatLng(51.50713981232172, -0.12840270996093753),
      zoom: 14,
    );
    final GoogleMapController controller = await mapController.future;
    controller.animateCamera(CameraUpdate.newCameraPosition(cameraPosition));
    setState(() {});
  }

  String formatDate(DateTime date) {
    return DateFormat('d MMMM yyyy, h:mm a').format(date);
  }

  @override
  void initState() {
    addLocationToMap();

    // print("yes// page loaded");

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Workshop preview')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Event image
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  widget.model.workshopImageUrl.isNotEmpty
                      ? widget.model.workshopImageUrl
                      : "https://images.unsplash.com/photo-1506765515384-028b60a970df",
                  height: 230,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder:
                      (_, __, ___) => Container(
                        height: 230,
                        width: double.infinity,
                        color: Colors.grey.shade200,
                        child: const Icon(Icons.image_not_supported),
                      ),
                ),
              ),
              Obx(() {
                final userUID =
                    _userProfileController.userProfile.value?.userUID;
                final isParticipant =
                    userUID != null &&
                    widget.model.participantList.contains(userUID);
                if (isParticipant) {
                  return Container(
                    margin: const EdgeInsets.symmetric(vertical: 12),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.green[50],
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.green),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.check_circle, color: Colors.green[700]),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'You are part of this workshop.\nCheck the booking details page to see more details.',
                            style: TextStyle(
                              color: Colors.green[900],
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }
                return SizedBox.shrink();
              }),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      widget.model.workshopName,
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const SizedBox(height: 10),
                    // category
                    Row(
                      children: [
                        Icon(Icons.category, size: 20),
                        SizedBox(width: 8),
                        Text(
                          widget.model.workshopCategory,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    // Time & date
                    Row(
                      children: [
                        Icon(Icons.access_time, size: 20),
                        SizedBox(width: 8),
                        Text(
                          formatDate(
                            DateTime(
                              widget.model.workshopDate.year,
                              widget.model.workshopDate.month,
                              widget.model.workshopDate.day,
                              widget.model.workshopTime.hour,
                              widget.model.workshopTime.minute,
                            ),
                          ),
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    // Location
                    Row(
                      children: [
                        Icon(Icons.location_on, size: 20),
                        SizedBox(width: 8),
                        Text(
                          widget.model.workshopLocation,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Icon(Icons.people, size: 20),
                        const SizedBox(width: 4),
                        SizedBox(width: 8),
                        Text(
                          '${widget.model.participantList.length} Attendees',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.chair_rounded, size: 20),
                            const SizedBox(width: 4),
                            SizedBox(width: 8),
                            Text(
                              'Pending Seats: ${_pendingSeats()}',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color:
                                widget.model.workshopWithTicket
                                    ? Colors.green[100]
                                    : Colors.grey[300],
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            widget.model.workshopWithTicket
                                ? 'With ticket'
                                : 'Without ticket',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color:
                                  widget.model.workshopWithTicket
                                      ? Colors.green[900]
                                      : Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Divider(),

                    const SizedBox(height: 16),

                    // About the workshop
                    Text(
                      'About the workshop',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      widget.model.workshopDescription,
                      style: TextStyle(fontSize: 16),
                    ),
                    Divider(),
                    const SizedBox(height: 15),

                    Text(
                      'Tags:',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children:
                          widget.model.workshopTags.map<Widget>((tag) {
                            return Card(
                              color: ColorConstant.nookBlue,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                child: Text(
                                  tag,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                    ),
                    const SizedBox(height: 15),
                    const Divider(),
                    // Ticket Info

                    // Created by
                    Text(
                      'workshop created by:',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: CircleAvatar(
                                    radius: 30,
                                    backgroundColor: Colors.grey[200],
                                    child: ClipOval(
                                      child: CachedNetworkImage(
                                        imageUrl:
                                            widget
                                                .model
                                                .workshopOrganizerImageUrl,
                                        width: 60,
                                        height: 60,
                                        fit: BoxFit.cover,
                                        placeholder:
                                            (context, url) => const SizedBox(
                                              width: 30,
                                              height: 30,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2,
                                              ),
                                            ),
                                        errorWidget:
                                            (context, url, error) => const Icon(
                                              Icons.error,
                                              size: 30,
                                            ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.5,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        widget.model.workshopOrganizerName,
                                        style: const TextStyle(fontSize: 20),
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 1,
                                      ),
                                      Text(widget.model.workshopOrganizerEmail),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                    const Divider(),
                    SizedBox(height: 20),
                    // Google Map Card
                    Text(
                      'workshop location:',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    SizedBox(
                      height: 300,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: GoogleMap(
                          initialCameraPosition: CameraPosition(
                            target: LatLng(
                              widget.model.workshopLocationLatitude,
                              widget.model.workshopLocationLongitude,
                            ),
                            zoom: 12,
                          ),
                          markers: {
                            Marker(
                              markerId: MarkerId('selected-location'),
                              position: LatLng(
                                widget.model.workshopLocationLatitude,
                                widget.model.workshopLocationLongitude,
                              ),
                            ),
                          },
                          liteModeEnabled: true,
                          zoomControlsEnabled: false,
                          myLocationButtonEnabled: false,
                        ),
                      ),
                    ),
                    SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      // Add floating container with Participate button
      bottomNavigationBar: SafeArea(
        child: Obx(() {
          final userUID = _userProfileController.userProfile.value?.userUID;
          final isParticipant =
              userUID != null && widget.model.participantList.contains(userUID);
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: Offset(0, -2),
                ),
              ],
            ),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed:
                    isParticipant
                        ? null
                        : () {
                          Get.to(
                            () => WorkshopParticipatePage(
                              workshopModel: widget.model,
                            ),
                          );
                        },
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      isParticipant ? Colors.grey : ColorConstant.nookBlue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  isParticipant ? 'Already Participated' : 'Participate',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  int _pendingSeats() {
    int total = int.tryParse(widget.model.totalSeatingCapacity) ?? 0;
    int taken = widget.model.participantList.length;
    return (total - taken).clamp(0, total);
  }
}
