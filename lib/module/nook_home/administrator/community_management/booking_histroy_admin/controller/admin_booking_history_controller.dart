import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/purchase_ticket/purchase_event_ticket_model.dart';
import 'package:nook_by_the_deccan_forum/data/models/purchase_ticket/purchase_meeting_ticket_model.dart';
import 'package:nook_by_the_deccan_forum/data/models/purchase_ticket/purchase_workshop_ticket_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/nook_data_home_controller.dart';

class AdminBookingHistoryController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final NookDataHomeController _nookDataController =
      Get.find<NookDataHomeController>();

  // Observable lists for different booking types
  final RxList<PurchaseEventTicketModel> eventBookings =
      <PurchaseEventTicketModel>[].obs;
  final RxList<PurchaseWorkshopTicketModel> workshopBookings =
      <PurchaseWorkshopTicketModel>[].obs;
  final RxList<PurchaseMeetingTicketModel> meetingBookings =
      <PurchaseMeetingTicketModel>[].obs;

  // Loading states
  final RxBool isLoadingEvents = false.obs;
  final RxBool isLoadingWorkshops = false.obs;
  final RxBool isLoadingMeetings = false.obs;
  final RxBool isLoading = false.obs;

  // Filter states
  final RxString selectedFilter = 'all'.obs;
  final RxString selectedDateRange = 'all'.obs;

  // Statistics
  final RxInt totalEventBookings = 0.obs;
  final RxInt totalWorkshopBookings = 0.obs;
  final RxInt totalMeetingBookings = 0.obs;
  final RxDouble totalRevenue = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    log("BookingHistoryController: Initializing...");
    fetchAllBookings();
  }

  /// Fetch all booking data for the current nook
  Future<void> fetchAllBookings() async {
    try {
      isLoading.value = true;
      final nookID = _nookDataController.nookModel.value?.docID;

      if (nookID == null) {
        log("BookingHistoryController: No nook ID available");
        return;
      }

      log("BookingHistoryController: Fetching bookings for nook: $nookID");

      // Fetch all booking types concurrently
      await Future.wait([
        fetchEventBookings(nookID),
        fetchWorkshopBookings(nookID),
        fetchMeetingBookings(nookID),
      ]);

      _calculateStatistics();
    } catch (e) {
      log("BookingHistoryController: Error fetching bookings: $e");
    } finally {
      isLoading.value = false;
    }
  }

  /// Fetch event bookings
  Future<void> fetchEventBookings(String nookID) async {
    try {
      isLoadingEvents.value = true;

      final snapshot =
          await _firestore
              .collection('nook')
              .doc(nookID)
              .collection('eventBooking')
              .orderBy('purchaseTime', descending: true)
              .get();

      eventBookings.value =
          snapshot.docs
              .map((doc) => PurchaseEventTicketModel.fromMap(doc.data()))
              .toList();

      log(
        "BookingHistoryController: Fetched ${eventBookings.length} event bookings",
      );
    } catch (e) {
      log("BookingHistoryController: Error fetching event bookings: $e");
    } finally {
      isLoadingEvents.value = false;
    }
  }

  /// Fetch workshop bookings
  Future<void> fetchWorkshopBookings(String nookID) async {
    try {
      isLoadingWorkshops.value = true;

      final snapshot =
          await _firestore
              .collection('nook')
              .doc(nookID)
              .collection('workshopBooking')
              .orderBy('purchaseTime', descending: true)
              .get();

      workshopBookings.value =
          snapshot.docs
              .map((doc) => PurchaseWorkshopTicketModel.fromMap(doc.data()))
              .toList();

      log(
        "BookingHistoryController: Fetched ${workshopBookings.length} workshop bookings",
      );
    } catch (e) {
      log("BookingHistoryController: Error fetching workshop bookings: $e");
    } finally {
      isLoadingWorkshops.value = false;
    }
  }

  /// Fetch meeting bookings
  Future<void> fetchMeetingBookings(String nookID) async {
    try {
      isLoadingMeetings.value = true;

      final snapshot =
          await _firestore
              .collection('nook')
              .doc(nookID)
              .collection('MeetingsBooking')
              .orderBy('purchaseTime', descending: true)
              .get();

      meetingBookings.value =
          snapshot.docs
              .map((doc) => PurchaseMeetingTicketModel.fromMap(doc.data()))
              .toList();

      log(
        "BookingHistoryController: Fetched ${meetingBookings.length} meeting bookings",
      );
    } catch (e) {
      log("BookingHistoryController: Error fetching meeting bookings: $e");
    } finally {
      isLoadingMeetings.value = false;
    }
  }

  /// Calculate statistics from booking data
  void _calculateStatistics() {
    totalEventBookings.value = eventBookings.length;
    totalWorkshopBookings.value = workshopBookings.length;
    totalMeetingBookings.value = meetingBookings.length;

    // Calculate total revenue
    double eventRevenue = eventBookings
        .where((booking) => !booking.isFreeTicket)
        .fold(0.0, (sum, booking) => sum + booking.ticketPrice);

    double workshopRevenue = workshopBookings
        .where((booking) => !booking.isFreeTicket)
        .fold(0.0, (sum, booking) => sum + booking.ticketPrice);

    double meetingRevenue = meetingBookings
        .where((booking) => !booking.isFreeTicket)
        .fold(0.0, (sum, booking) => sum + booking.ticketPrice);

    totalRevenue.value = eventRevenue + workshopRevenue + meetingRevenue;
  }

  /// Filter bookings by type
  void filterBookings(String filter) {
    selectedFilter.value = filter;
  }

  /// Filter bookings by date range
  void filterByDateRange(String range) {
    selectedDateRange.value = range;
  }

  /// Get filtered bookings based on current filter
  List<dynamic> getFilteredBookings() {
    switch (selectedFilter.value) {
      case 'events':
        return eventBookings;
      case 'workshops':
        return workshopBookings;
      case 'meetings':
        return meetingBookings;
      default:
        return [...eventBookings, ...workshopBookings, ...meetingBookings];
    }
  }

  /// Refresh all booking data
  Future<void> refreshBookings() async {
    await fetchAllBookings();
  }

  /// Get booking statistics for display
  Map<String, dynamic> getBookingStatistics() {
    return {
      'totalBookings':
          totalEventBookings.value +
          totalWorkshopBookings.value +
          totalMeetingBookings.value,
      'eventBookings': totalEventBookings.value,
      'workshopBookings': totalWorkshopBookings.value,
      'meetingBookings': totalMeetingBookings.value,
      'totalRevenue': totalRevenue.value,
    };
  }
}
