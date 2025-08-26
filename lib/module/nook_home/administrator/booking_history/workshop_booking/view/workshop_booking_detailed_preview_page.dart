import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';

import '../../../../../../data/models/purchase_ticket/purchase_workshop_ticket_model.dart';

class WorkshopBookingDetailedPreviewPage extends StatefulWidget {
  final PurchaseWorkshopTicketModel ticket;
  const WorkshopBookingDetailedPreviewPage({super.key, required this.ticket});

  @override
  State<WorkshopBookingDetailedPreviewPage> createState() =>
      _WorkshopBookingDetailedPreviewPageState();
}

class _WorkshopBookingDetailedPreviewPageState
    extends State<WorkshopBookingDetailedPreviewPage> {
  @override
  Widget build(BuildContext context) {
    final ticket = widget.ticket;
    return Scaffold(
      appBar: AppBar(title: const Text('Ticket Details'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Event Image
            const SizedBox(height: 24),
            // Big QR Code
            if (ticket.ticketQrCodeURL.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 16,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: Image.network(
                  ticket.ticketQrCodeURL,
                  height: 200,
                  width: 200,
                  fit: BoxFit.contain,
                ),
              ),
            const SizedBox(height: 24),
            // User Info Section
            _sectionHeader('User Info'),
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundImage:
                              ticket.userImageURL.isNotEmpty
                                  ? NetworkImage(ticket.userImageURL)
                                  : null,
                          radius: 28,
                          child:
                              ticket.userImageURL.isEmpty
                                  ? const Icon(Icons.person)
                                  : null,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                ticket.userName,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                ticket.userPhoneNumber,
                                style: const TextStyle(color: Colors.grey),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                ticket.userEmail,
                                style: const TextStyle(color: Colors.grey),
                              ),
                              const SizedBox(height: 4),
                              _infoRow('User UID', ticket.userUID),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            // Event Info Section
            _sectionHeader('Event Info'),
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (ticket.workshopImageURL.isNotEmpty)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.network(
                          ticket.workshopImageURL,
                          height: 180,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    SizedBox(height: 10),
                    _infoRow('Event Name', ticket.workshopName),
                    _infoRow('Event ID', ticket.workshopID),
                    _infoRow('Description', ticket.workshopDiscription),
                    _infoRow('Category', ticket.workshopCategory),
                    _infoRow('Event Time', _formatDate(ticket.workshopTime)),
                    _infoRow('Location Name', ticket.workshopLocationName),
                    SizedBox(height: 10),
                    // Google Map preview for event location
                    (ticket.workshopLocationLatitude != 0 &&
                            ticket.workshopLocationLongitude != 0)
                        ? SizedBox(
                          height: 200,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: GoogleMap(
                              initialCameraPosition: CameraPosition(
                                target: LatLng(
                                  ticket.workshopLocationLatitude,
                                  ticket.workshopLocationLongitude,
                                ),
                                zoom: 15,
                              ),
                              markers: {
                                Marker(
                                  markerId: const MarkerId('selected-location'),
                                  position: LatLng(
                                    ticket.workshopLocationLatitude,
                                    ticket.workshopLocationLongitude,
                                  ),
                                ),
                              },
                              liteModeEnabled: true,
                              zoomControlsEnabled: false,
                              myLocationButtonEnabled: false,
                            ),
                          ),
                        )
                        : Container(
                          height: 200,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.grey),
                            color: Colors.grey[100],
                          ),
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: const [
                                Icon(
                                  Icons.pin_drop_sharp,
                                  size: 48,
                                  color: Colors.grey,
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'Location preview not available. Select the event location.',
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ],
                            ),
                          ),
                        ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            // Ticket Info Section
            _sectionHeader('Ticket Info'),
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _infoRow('Ticket Number', ticket.ticketNumber),
                    _infoRow('Category', ticket.ticketCategory),
                    _infoRow(
                      'Price',
                      ticket.isFreeTicket
                          ? 'Free'
                          : '₹${ticket.ticketPrice.toStringAsFixed(2)}',
                    ),
                    _infoRow(
                      'Is Free ticket',
                      ticket.isFreeTicket ? 'Yes' : 'No',
                    ),
                    _infoRow('Purchase Time', _formatDate(ticket.purchaseTime)),
                    _infoRow(
                      'Ticket Status',
                      ticket.isTicketUsed ? 'Used' : 'Not Used',
                      valueColor:
                          ticket.isTicketUsed ? Colors.green : Colors.blue,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            // Payment Info Section
            _sectionHeader('Payment Info'),
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _infoRow('Payment Method', ticket.paymentMethod),
                    _infoRow('Transaction ID', ticket.transactionID),
                    _infoRow('Payment Status', ticket.paymentStatus),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            // Creative Footer
            Text(
              'Show this QR code at the event entrance to validate your ticket.',
              style: TextStyle(
                fontSize: 16,
                color: Colors.deepPurple.shade700,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            if (ticket.isTicketUsed)
              Chip(
                label: const Text('Ticket Already Used'),
                backgroundColor: Colors.red.shade100,
                labelStyle: const TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.deepPurple,
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value, {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Text('$label: ', style: const TextStyle(fontWeight: FontWeight.w600)),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                color: valueColor ?? Colors.black87,
                fontWeight: FontWeight.w500,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    final day = date.day;
    final month = DateFormat('MMMM').format(date); // Full month name
    final year = date.year;
    final hour = date.hour % 12 == 0 ? 12 : date.hour % 12;
    final minute = date.minute.toString().padLeft(2, '0');
    final period = date.hour >= 12 ? 'pm' : 'am';
    return '$day $month $year at $hour.$minute $period';
  }
}
