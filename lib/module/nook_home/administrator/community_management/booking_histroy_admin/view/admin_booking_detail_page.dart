import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/data/models/purchase_ticket/purchase_event_ticket_model.dart';
import 'package:nook_by_the_deccan_forum/data/models/purchase_ticket/purchase_meeting_ticket_model.dart';
import 'package:nook_by_the_deccan_forum/data/models/purchase_ticket/purchase_workshop_ticket_model.dart';

class AdminBookingDetailPage extends StatelessWidget {
  final dynamic booking;

  const AdminBookingDetailPage({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Booking Details',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: ColorConstant.nookBlue,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildBookingHeader(),
            const SizedBox(height: 20),
            _buildUserSection(),
            const SizedBox(height: 20),
            _buildEventSection(),
            const SizedBox(height: 20),
            _buildPaymentSection(),
            const SizedBox(height: 20),
            _buildTicketSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildBookingHeader() {
    String title = '';
    String category = '';
    Color categoryColor = ColorConstant.nookBlue;
    IconData categoryIcon = Icons.event;

    if (booking is PurchaseEventTicketModel) {
      title = booking.eventName;
      category = 'Event';
      categoryColor = ColorConstant.nookBlue;
      categoryIcon = Icons.event;
    } else if (booking is PurchaseWorkshopTicketModel) {
      title = booking.workshopName;
      category = 'Workshop';
      categoryColor = ColorConstant.watermelonRed;
      categoryIcon = Icons.work;
    } else if (booking is PurchaseMeetingTicketModel) {
      title = booking.meetingName;
      category = 'Meeting';
      categoryColor = ColorConstant.frenchSkyBlue;
      categoryIcon = Icons.meeting_room;
    }

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: categoryColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(categoryIcon, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category,
                      style: TextStyle(
                        color: categoryColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: booking.isFreeTicket ? Colors.green : Colors.orange,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  booking.isFreeTicket ? 'FREE' : 'PAID',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildUserSection() {
    return _buildSectionCard('User Information', Icons.person, [
      _buildDetailRow('Name', booking.userName),
      _buildDetailRow('Email', booking.userEmail),
      _buildDetailRow('Phone', booking.userPhoneNumber),
      _buildDetailRow('User ID', booking.userUID),
    ]);
  }

  Widget _buildEventSection() {
    String eventName = '';
    String location = '';
    DateTime eventTime = DateTime.now();
    String description = '';

    if (booking is PurchaseEventTicketModel) {
      eventName = booking.eventName;
      location = booking.eventLocationName;
      eventTime = booking.eventTime;
      description = booking.eventDiscription;
    } else if (booking is PurchaseWorkshopTicketModel) {
      eventName = booking.workshopName;
      location = booking.workshopLocationName;
      eventTime = booking.workshopTime;
      description = booking.workshopDiscription;
    } else if (booking is PurchaseMeetingTicketModel) {
      eventName = booking.meetingName;
      location = booking.meetingLocationName;
      eventTime = booking.meetingTime;
      description = booking.meetingDiscription;
    }

    return _buildSectionCard('Event Details', Icons.event, [
      _buildDetailRow('Event Name', eventName),
      _buildDetailRow('Location', location),
      _buildDetailRow(
        'Date',
        DateFormat('EEEE, MMMM dd, yyyy').format(eventTime),
      ),
      _buildDetailRow('Time', DateFormat('hh:mm a').format(eventTime)),
      _buildDetailRow('Description', description, isDescription: true),
    ]);
  }

  Widget _buildPaymentSection() {
    return _buildSectionCard('Payment Information', Icons.payment, [
      _buildDetailRow(
        'Payment Method',
        booking.paymentMethod.isEmpty ? 'N/A' : booking.paymentMethod,
      ),
      _buildDetailRow(
        'Transaction ID',
        booking.transactionID.isEmpty ? 'N/A' : booking.transactionID,
      ),
      _buildDetailRow('Payment Status', booking.paymentStatus),
      _buildDetailRow(
        'Ticket Price',
        booking.isFreeTicket
            ? 'Free'
            : '₹${booking.ticketPrice.toStringAsFixed(2)}',
      ),
      _buildDetailRow(
        'Purchase Date',
        DateFormat('EEEE, MMMM dd, yyyy').format(booking.purchaseTime),
      ),
      _buildDetailRow(
        'Purchase Time',
        DateFormat('hh:mm a').format(booking.purchaseTime),
      ),
    ]);
  }

  Widget _buildTicketSection() {
    return _buildSectionCard('Ticket Information', Icons.confirmation_number, [
      _buildDetailRow('Ticket Number', booking.ticketNumber),
      _buildDetailRow('Ticket Category', booking.ticketCategory),
      _buildDetailRow('Ticket Used', booking.isTicketUsed ? 'Yes' : 'No'),
      _buildDetailRow(
        'QR Code URL',
        booking.ticketQrCodeURL.isEmpty ? 'N/A' : 'Available',
      ),
      _buildDetailRow('Booking ID', booking.docID),
    ]);
  }

  Widget _buildSectionCard(String title, IconData icon, List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: ColorConstant.nookBlue, size: 24),
              const SizedBox(width: 12),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }

  Widget _buildDetailRow(
    String label,
    String value, {
    bool isDescription = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              color: Colors.grey[800],
              fontSize: isDescription ? 14 : 16,
              fontWeight: isDescription ? FontWeight.normal : FontWeight.w500,
            ),
            maxLines: isDescription ? 3 : 1,
            overflow: isDescription ? TextOverflow.ellipsis : null,
          ),
        ],
      ),
    );
  }
}
