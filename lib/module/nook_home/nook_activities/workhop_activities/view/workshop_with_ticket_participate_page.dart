import 'package:flutter/material.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/data/models/event/event_model.dart';
import 'package:nook_by_the_deccan_forum/data/models/workshop/workshop_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/workhop_activities/view/workshop_ticket_purchase_check_out_page.dart';

// ignore: must_be_immutable
class WorkshopWithTicketParticipatePage extends StatefulWidget {
  WorkshopModel workshopModel;
  WorkshopWithTicketParticipatePage({super.key, required this.workshopModel});

  @override
  State<WorkshopWithTicketParticipatePage> createState() =>
      _WorkshopWithTicketParticipatePageState();
}

class _WorkshopWithTicketParticipatePageState
    extends State<WorkshopWithTicketParticipatePage> {
  // Helper to generate a 5-digit unique ID for each ticket type
  String _generateTicketId(String type) {
    // Simple hash: eventID + type, take last 5 digits of hashCode
    final base = widget.workshopModel.workshopID + type;
    final hash = base.hashCode.abs().toString();
    return hash
        .padLeft(5, '0')
        .substring(hash.length >= 5 ? hash.length - 5 : 0);
  }

  Widget _buildTicketCard(String type, String price, VoidCallback onTap) {
    if (price.isEmpty) return SizedBox.shrink();
    return Center(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: MediaQuery.of(context).size.width * 0.9,
          margin: EdgeInsets.symmetric(vertical: 18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(32),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 30,
                spreadRadius: 15,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: Stack(
            children: [
              // Ticket stub effect (left)
              Positioned(
                left: -24,
                top: 40,
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: ColorConstant.nookBlue,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              // Ticket stub effect (right)
              Positioned(
                right: -24,
                bottom: 40,
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: ColorConstant.nookBlue,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 32,
                  horizontal: 32,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.confirmation_num_rounded,
                          color: ColorConstant.frenchSkyBlue,
                          size: 36,
                        ),
                        SizedBox(width: 12),
                        Text(
                          '$type Ticket',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: ColorConstant.nookBlue,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 18),
                    Row(
                      children: [
                        Icon(Icons.numbers, color: Colors.white70, size: 22),
                        SizedBox(width: 8),
                        Text(
                          'Ticket Number: ${_generateTicketId(type)}',
                          style: TextStyle(
                            fontSize: 18,
                            color: ColorConstant.nookBlue,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.euro,
                              color: ColorConstant.nookBlue,
                              size: 28,
                            ),
                            SizedBox(width: 6),
                            Text(
                              price,
                              style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                        // Barcode (fake, for visual effect)
                        SizedBox(
                          height: 48,
                          width: 80,
                          child: CustomPaint(painter: _BarcodePainter()),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Select ticket"), centerTitle: true),
      body: ListView(
        padding: EdgeInsets.only(bottom: 20),
        children: [
          if (widget.workshopModel.vipTicketPrice.isNotEmpty)
            _buildTicketCard('VIP', widget.workshopModel.vipTicketPrice, () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder:
                      (context) => WorkshopTicketPurchaseCheckOutPage(
                        ticketNumber: _generateTicketId('VIP'),
                        ticketType: 'VIP',
                        price: widget.workshopModel.vipTicketPrice,
                        workshopModel: widget.workshopModel,
                      ),
                ),
              );
            }),
          if (widget.workshopModel.regularTicketPrice.isNotEmpty)
            _buildTicketCard(
              'Regular',
              widget.workshopModel.regularTicketPrice,
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder:
                        (context) => WorkshopTicketPurchaseCheckOutPage(
                          ticketNumber: _generateTicketId('Regular'),
                          ticketType: 'Regular',
                          price: widget.workshopModel.regularTicketPrice,
                          workshopModel: widget.workshopModel,
                        ),
                  ),
                );
              },
            ),
          if (widget.workshopModel.earlyBirdTicketPrice.isNotEmpty)
            _buildTicketCard(
              'Early Bird',
              widget.workshopModel.earlyBirdTicketPrice,
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder:
                        (context) => WorkshopTicketPurchaseCheckOutPage(
                          ticketNumber: _generateTicketId('Early Bird'),
                          ticketType: 'Early Bird',
                          price: widget.workshopModel.earlyBirdTicketPrice,
                          workshopModel: widget.workshopModel,
                        ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}

class _BarcodePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint =
        Paint()
          ..color = Colors.black
          ..strokeWidth = 2;
    final barCount = 12;
    for (int i = 0; i < barCount; i++) {
      final x = i * size.width / barCount;
      final barHeight = (i % 3 == 0) ? size.height : size.height * 0.8;
      canvas.drawLine(Offset(x, 0), Offset(x, barHeight), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Placeholder for TicketPurchasePage
class TicketPurchasePage extends StatelessWidget {
  final String ticketType;
  final String price;
  final EventModel eventModel;

  const TicketPurchasePage({
    super.key,
    required this.ticketType,
    required this.price,
    required this.eventModel,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Purchase $ticketType Ticket')),
      body: Center(
        child: Text('Purchase page for $ticketType ticket (Price: $price)'),
      ),
    );
  }
}
