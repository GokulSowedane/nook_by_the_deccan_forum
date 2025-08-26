import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/workshop/workshop_model.dart';

import '../../../../../core/constants/colors.dart';
import '../../../../user/controller/user_profile_controller.dart';
import '../controller/workshop_participate_controller.dart';

// ignore: must_be_immutable
class WorkshopWithoutTicketParticipatePage extends StatefulWidget {
  final String ticketType;
  final String ticketNumber;
  final String price;
  final WorkshopModel workshopModel;
  const WorkshopWithoutTicketParticipatePage({
    super.key,
    required this.workshopModel,
    required this.price,
    required this.ticketNumber,
    required this.ticketType,
  });

  @override
  State<WorkshopWithoutTicketParticipatePage> createState() =>
      _WorkshopWithoutTicketParticipatePageState();
}

class _WorkshopWithoutTicketParticipatePageState
    extends State<WorkshopWithoutTicketParticipatePage> {
  final UserProfileController userProfileController = Get.put(
    UserProfileController(),
  );
  final WorkshopParticipateController workshopParticipateController = Get.put(
    WorkshopParticipateController(),
  );

  bool _acceptedPolicy = false;

  Widget _buildUserDetails(UserProfileController userProfileController) {
    final user = userProfileController.userProfile.value;
    if (user == null) {
      return Center(child: CircularProgressIndicator());
    }
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: 50,
            backgroundImage:
                user.userImageURL != null && user.userImageURL!.isNotEmpty
                    ? NetworkImage(user.userImageURL!)
                    : null,
            child:
                user.userImageURL == null || user.userImageURL!.isEmpty
                    ? Icon(Icons.person, size: 36)
                    : null,
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${user.firstName ?? ''} ${user.lastName ?? ''}',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
                SizedBox(height: 10),
                if (user.emailId != null)
                  Text(user.emailId!, style: TextStyle(fontSize: 16)),
                SizedBox(height: 10),
                if (user.phoneNumber != null)
                  Text(user.phoneNumber!, style: TextStyle(fontSize: 16)),
                if (user.ageGroup != null)
                  Text(
                    'Age group: ${user.ageGroup!}',
                    style: TextStyle(fontSize: 16),
                  ),
                if (user.gender != null)
                  Text(
                    'Gender: ${user.gender!}',
                    style: TextStyle(fontSize: 16),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTicketCard({
    required String type,
    required String price,
    required String ticketNumber,
    required VoidCallback onPay,
    required bool isPayEnabled,
  }) {
    if (price.isEmpty) return SizedBox.shrink();
    return Center(
      child: Container(
        width: 350,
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
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 32),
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
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.euro, color: ColorConstant.nookBlue, size: 28),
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
                ],
              ),
              SizedBox(height: 18),
              Row(
                children: [
                  Text(
                    'Ticket number: $ticketNumber',
                    style: TextStyle(
                      fontSize: 18,
                      color: ColorConstant.nookBlue,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPolicyCheckbox() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Checkbox(
            activeColor: ColorConstant.nookBlue,
            value: _acceptedPolicy,
            onChanged: (value) {
              setState(() {
                _acceptedPolicy = value ?? false;
              });
            },
          ),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: TextStyle(color: Colors.black, fontSize: 15),
                children: [
                  TextSpan(text: 'I accept the '),
                  TextSpan(
                    text: 'Privacy policy',
                    style: TextStyle(
                      color: ColorConstant.nookBlue,
                      decoration: TextDecoration.underline,
                      fontWeight: FontWeight.bold,
                    ),
                    // Optionally, you can add a recognizer for tap events
                  ),
                  TextSpan(text: ' and '),
                  TextSpan(
                    text: 'Terms of service',
                    style: TextStyle(
                      color: ColorConstant.nookBlue,
                      decoration: TextDecoration.underline,
                      fontWeight: FontWeight.bold,
                    ),
                    // Optionally, you can add a recognizer for tap events
                  ),
                  TextSpan(text: ' of the company to purchase the ticket.'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPolicyPoints() {
    final List<String> points = [
      'Tickets are non-refundable and non-transferable.',
      'Entry is allowed only with a valid ticket and ID proof.',
      'The workshop organizer reserves the right to admission.',
      'Please arrive at least 15 minutes before the workshop start time.',
      'By purchasing, you agree to abide by all workshop rules and regulations.',
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Important ticket purchase policy:',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: ColorConstant.nookBlue,
            ),
          ),
          SizedBox(height: 10),
          ...points.map(
            (point) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('• ', style: TextStyle(fontSize: 16)),
                  Expanded(child: Text(point, style: TextStyle(fontSize: 16))),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Join with free registration')),
      body: ListView(
        children: [
          const SizedBox(height: 16),
          Obx(() => _buildUserDetails(userProfileController)),
          _buildTicketCard(
            type: widget.ticketType,
            price: widget.price,
            ticketNumber: widget.ticketNumber,
            isPayEnabled: _acceptedPolicy,
            onPay: () {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('Proceeding to pay...')));
            },
          ),

          _buildPolicyPoints(),
          _buildPolicyCheckbox(),
          SizedBox(height: 30),

          Center(
            child: ElevatedButton(
              onPressed:
                  _acceptedPolicy
                      ? () async {
                        // Show the loading dialog
                        showDialog(
                          context: context,
                          barrierDismissible:
                              false, // Prevents dismissing by tapping outside or back button
                          builder:
                              (context) => const Dialog(
                                backgroundColor: Colors.transparent,
                                child: Center(
                                  child: CircularProgressIndicator(),
                                ),
                              ),
                        );

                        // Execute the purchase
                        await workshopParticipateController
                            .executeFreeTicketPurchase(
                              ticketNumber: widget.ticketNumber,
                              workshopModel: widget.workshopModel,
                              ticketCategory: widget.ticketType,
                              ticketPrice: double.parse(widget.price),
                            );

                        // Dismiss the dialog
                        if (context.mounted) Get.close(3);
                      }
                      : null,
              style: ElevatedButton.styleFrom(
                minimumSize: Size(150, 50),
                backgroundColor: ColorConstant.nookBlue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text('Proceed', style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}
