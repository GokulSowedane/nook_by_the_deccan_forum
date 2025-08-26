import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/data/models/purchase_ticket/purchase_workshop_ticket_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/nook_data_home_controller.dart';

import 'workshop_booking_detailed_preview_page.dart';

class WorkshopBookingMainPage extends StatefulWidget {
  const WorkshopBookingMainPage({super.key});

  @override
  State<WorkshopBookingMainPage> createState() =>
      _WorkshopBookingMainPageState();
}

class _WorkshopBookingMainPageState extends State<WorkshopBookingMainPage> {
  late Future<List<PurchaseWorkshopTicketModel>> _futureBookings;

  @override
  void initState() {
    super.initState();
    _futureBookings = fetchUserBookings();
  }

  Future<List<PurchaseWorkshopTicketModel>> fetchUserBookings() async {
    final userUID = FirebaseAuth.instance.currentUser?.uid;
    final nookId = Get.find<NookDataHomeController>().nookModel.value?.docID;
    if (userUID == null || nookId == null) return [];
    final snapshot =
        await FirebaseFirestore.instance
            .collection('nook')
            .doc(nookId)
            .collection('workshopBooking')
            .where('userUID', isEqualTo: userUID)
            .orderBy('purchaseTime', descending: true)
            .get();
    return snapshot.docs
        .map((doc) => PurchaseWorkshopTicketModel.fromMap(doc.data()))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Workshop Bookings'),
        centerTitle: true,
      ),
      body: FutureBuilder<List<PurchaseWorkshopTicketModel>>(
        future: _futureBookings,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            log(snapshot.toString());
            return Center(child: Text('Error: \\${snapshot.error}'));
          }
          final bookings = snapshot.data ?? [];
          if (bookings.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.event_busy, size: 64, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  const Text(
                    'No event bookings found',
                    style: TextStyle(fontSize: 20, color: Colors.grey),
                  ),
                ],
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: bookings.length,
            itemBuilder: (context, index) {
              final booking = bookings[index];
              return _BookingCard(booking: booking);
            },
          );
        },
      ),
    );
  }
}

class _BookingCard extends StatelessWidget {
  final PurchaseWorkshopTicketModel booking;
  const _BookingCard({required this.booking});

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('d MMM yyyy, h:mm a');
    return Card(
      elevation: 6,
      margin: const EdgeInsets.only(bottom: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () {
          Get.to(WorkshopBookingDetailedPreviewPage(ticket: booking));
        },
        child: Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(18)),
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child:
                    booking.workshopImageURL.isNotEmpty
                        ? Image.network(
                          booking.workshopImageURL,
                          width: 80,
                          height: 80,
                          fit: BoxFit.cover,
                        )
                        : Container(
                          width: 80,
                          height: 80,
                          color: Colors.grey[200],
                          child: const Icon(
                            Icons.event,
                            size: 40,
                            color: Colors.grey,
                          ),
                        ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      booking.ticketCategory.toUpperCase(),
                      style: TextStyle(
                        color: Colors.blue.shade700,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Ticket Number:${booking.ticketNumber}',
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Price:${booking.isFreeTicket ? 'Free' : '€${booking.ticketPrice.toStringAsFixed(2)}'}',
                      style: TextStyle(
                        fontSize: 13,
                        color:
                            booking.isFreeTicket
                                ? Colors.green
                                : Colors.deepPurple,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Booked on: ${dateFormat.format(booking.purchaseTime)}',
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          booking.isTicketUsed
                              ? Icons.check_circle
                              : Icons.radio_button_unchecked,
                          color:
                              booking.isTicketUsed
                                  ? Colors.green
                                  : ColorConstant.nookBlue,
                          size: 18,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          booking.isTicketUsed ? 'Used' : 'Not Used',
                          style: TextStyle(
                            color:
                                booking.isTicketUsed
                                    ? Colors.green
                                    : ColorConstant.nookBlue,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              if (booking.ticketQrCodeURL.isNotEmpty) ...[
                const SizedBox(width: 8),
                Tooltip(
                  message: 'Show QR',
                  child: Icon(Icons.qr_code, color: Colors.blueGrey, size: 32),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
