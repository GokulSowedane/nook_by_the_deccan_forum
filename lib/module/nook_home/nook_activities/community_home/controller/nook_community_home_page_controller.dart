import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/meetings/meetings_model.dart';
import 'package:nook_by_the_deccan_forum/data/models/workshop/workshop_model.dart';

import '../../../../../data/models/event/event_model.dart';
import '../../../../user/controller/user_profile_controller.dart';
import '../../../home/controller/nook_data_home_controller.dart';

class NookCommunityHomePageController extends GetxController
    with GetTickerProviderStateMixin {
  late TabController tabController;

  late final nookDataController = Get.find<NookDataHomeController>();
  late final UserProfileController userProfileController =
      Get.find<UserProfileController>();

  final tabs = ['Event', 'Workshop', 'Meetings', 'Community'];

  RxList<EventModel> events = <EventModel>[].obs;

  RxList<WorkshopModel> workshops = <WorkshopModel>[].obs;
  RxList<MeetingsModel> meetings = <MeetingsModel>[].obs;
  RxBool isLoadingEvents = false.obs;
  RxBool isLoadingWorkshop = false.obs;
  RxBool isLoadingMeeting = false.obs;

  StreamSubscription? _eventSubscription;
  StreamSubscription? _workshopSubscription;
  StreamSubscription? _meetingSubscription;

  @override
  void onInit() {
    tabController = TabController(length: tabs.length, vsync: this);
    isLoadingEvents.value = true;
    isLoadingWorkshop.value = true;
    isLoadingMeeting.value = true;

    _listenToEvents();
    _listenToWorkshop();
    _listenToMeetings();
    super.onInit();
  }

  void _listenToEvents() {
    final nookId = nookDataController.nookModel.value?.docID;
    if (nookId == null || nookId.isEmpty) {
      events.clear();
      isLoadingEvents.value = false;
      return;
    }
    _eventSubscription?.cancel();
    _eventSubscription = FirebaseFirestore.instance
        .collection('nook')
        .doc(nookId)
        .collection('events')
        .orderBy('eventDate', descending: true)
        .snapshots()
        .listen(
          (snapshot) {
            events.value =
                snapshot.docs
                    .map((doc) => EventModel.fromMap(doc.data()))
                    .toList();
            isLoadingEvents.value = false;
          },
          onError: (_) {
            events.clear();
            isLoadingEvents.value = false;
          },
        );
  }

  void _listenToWorkshop() {
    final nookId = nookDataController.nookModel.value?.docID;
    if (nookId == null || nookId.isEmpty) {
      workshops.clear();
      isLoadingWorkshop.value = false;
      return;
    }
    _workshopSubscription?.cancel();
    _workshopSubscription = FirebaseFirestore.instance
        .collection('nook')
        .doc(nookId)
        .collection('workshops')
        .orderBy('workshopDate', descending: true)
        .snapshots()
        .listen(
          (snapshot) {
            workshops.value =
                snapshot.docs
                    .map((doc) => WorkshopModel.fromMap(doc.data()))
                    .toList();
            isLoadingWorkshop.value = false;
          },
          onError: (_) {
            events.clear();
            isLoadingWorkshop.value = false;
          },
        );
  }

  void _listenToMeetings() {
    final nookId = nookDataController.nookModel.value?.docID;
    if (nookId == null || nookId.isEmpty) {
      workshops.clear();
      isLoadingMeeting.value = false;
      return;
    }
    _meetingSubscription?.cancel();
    _meetingSubscription = FirebaseFirestore.instance
        .collection('nook')
        .doc(nookId)
        .collection('meetings')
        .orderBy('meetingDate', descending: true)
        .snapshots()
        .listen(
          (snapshot) {
            meetings.value =
                snapshot.docs
                    .map((doc) => MeetingsModel.fromMap(doc.data()))
                    .toList();
            isLoadingMeeting.value = false;
          },
          onError: (_) {
            events.clear();
            isLoadingMeeting.value = false;
          },
        );
  }

  @override
  void onClose() {
    tabController.dispose();
    _eventSubscription?.cancel();
    _workshopSubscription?.cancel();

    super.onClose();
  }
}
