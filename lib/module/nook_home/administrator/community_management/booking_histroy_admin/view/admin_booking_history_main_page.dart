import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/data/models/purchase_ticket/purchase_event_ticket_model.dart';
import 'package:nook_by_the_deccan_forum/data/models/purchase_ticket/purchase_meeting_ticket_model.dart';
import 'package:nook_by_the_deccan_forum/data/models/purchase_ticket/purchase_workshop_ticket_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/community_management/booking_histroy_admin/controller/admin_booking_history_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/community_management/booking_histroy_admin/view/admin_booking_detail_page.dart';

class AdminBookingHistoryMainPage extends StatefulWidget {
  const AdminBookingHistoryMainPage({super.key});

  @override
  State<AdminBookingHistoryMainPage> createState() =>
      _BookingHistoryMainPageState();
}

class _BookingHistoryMainPageState extends State<AdminBookingHistoryMainPage>
    with TickerProviderStateMixin {
  late AdminBookingHistoryController controller;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    controller = Get.find<AdminBookingHistoryController>();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: _buildAppBar(),
      body: Column(
        children: [
          _buildStatisticsCards(),
          _buildTabBar(),
          Expanded(child: _buildTabBarView()),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: const Text('Booking History'),
      elevation: 0,
      actions: [
        IconButton(
          icon: const Icon(Icons.refresh),
          onPressed: () => controller.refreshBookings(),
        ),
      ],
    );
  }

  Widget _buildStatisticsCards() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Obx(() {
        final stats = controller.getBookingStatistics();
        return Row(
          children: [
            Expanded(
              child: _buildStatCard(
                'Total Bookings',
                stats['totalBookings'].toString(),
                Icons.book_online,
                ColorConstant.nookBlue,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildStatCard(
                'Total Revenue',
                '₹${stats['totalRevenue'].toStringAsFixed(2)}',
                Icons.attach_money,
                ColorConstant.watermelonRed,
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 24),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TabBar(
        controller: _tabController,
        indicator: BoxDecoration(
          color: ColorConstant.nookBlue,
          borderRadius: BorderRadius.circular(10),
        ),
        indicatorPadding: const EdgeInsets.all(4),
        indicatorSize: TabBarIndicatorSize.tab,
        labelColor: Colors.white,
        unselectedLabelColor: Colors.grey,
        labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        unselectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 14,
        ),
        labelPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
        tabs: const [
          Tab(text: 'All'),
          Tab(text: 'Events'),
          Tab(text: 'Workshops'),
          Tab(text: 'Meetings'),
        ],
      ),
    );
  }

  Widget _buildTabBarView() {
    return TabBarView(
      controller: _tabController,
      children: [
        _buildAllBookingsView(),
        _buildEventBookingsView(),
        _buildWorkshopBookingsView(),
        _buildMeetingBookingsView(),
      ],
    );
  }

  Widget _buildAllBookingsView() {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      final allBookings = controller.getFilteredBookings();

      if (allBookings.isEmpty) {
        return _buildEmptyState('No bookings found');
      }

      return ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: allBookings.length,
        itemBuilder: (context, index) {
          final booking = allBookings[index];
          return _buildBookingCard(booking);
        },
      );
    });
  }

  Widget _buildEventBookingsView() {
    return Obx(() {
      if (controller.isLoadingEvents.value) {
        return const Center(child: CircularProgressIndicator());
      }

      if (controller.eventBookings.isEmpty) {
        return _buildEmptyState('No event bookings found');
      }

      return ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: controller.eventBookings.length,
        itemBuilder: (context, index) {
          return _buildEventBookingCard(controller.eventBookings[index]);
        },
      );
    });
  }

  Widget _buildWorkshopBookingsView() {
    return Obx(() {
      if (controller.isLoadingWorkshops.value) {
        return const Center(child: CircularProgressIndicator());
      }

      if (controller.workshopBookings.isEmpty) {
        return _buildEmptyState('No workshop bookings found');
      }

      return ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: controller.workshopBookings.length,
        itemBuilder: (context, index) {
          return _buildWorkshopBookingCard(controller.workshopBookings[index]);
        },
      );
    });
  }

  Widget _buildMeetingBookingsView() {
    return Obx(() {
      if (controller.isLoadingMeetings.value) {
        return const Center(child: CircularProgressIndicator());
      }

      if (controller.meetingBookings.isEmpty) {
        return _buildEmptyState('No meeting bookings found');
      }

      return ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: controller.meetingBookings.length,
        itemBuilder: (context, index) {
          return _buildMeetingBookingCard(controller.meetingBookings[index]);
        },
      );
    });
  }

  Widget _buildBookingCard(dynamic booking) {
    if (booking is PurchaseEventTicketModel) {
      return _buildEventBookingCard(booking);
    } else if (booking is PurchaseWorkshopTicketModel) {
      return _buildWorkshopBookingCard(booking);
    } else if (booking is PurchaseMeetingTicketModel) {
      return _buildMeetingBookingCard(booking);
    }
    return const SizedBox.shrink();
  }

  Widget _buildEventBookingCard(PurchaseEventTicketModel booking) {
    return _buildBookingCardTemplate(
      title: booking.eventName,
      subtitle: booking.eventLocationName,
      date: booking.eventTime,
      purchaseDate: booking.purchaseTime,
      price: booking.ticketPrice,
      isFree: booking.isFreeTicket,
      ticketNumber: booking.ticketNumber,
      userName: booking.userName,
      userImage: booking.userImageURL,
      category: 'Event',
      categoryColor: ColorConstant.nookBlue,
      categoryIcon: Icons.event,
    );
  }

  Widget _buildWorkshopBookingCard(PurchaseWorkshopTicketModel booking) {
    return _buildBookingCardTemplate(
      title: booking.workshopName,
      subtitle: booking.workshopLocationName,
      date: booking.workshopTime,
      purchaseDate: booking.purchaseTime,
      price: booking.ticketPrice,
      isFree: booking.isFreeTicket,
      ticketNumber: booking.ticketNumber,
      userName: booking.userName,
      userImage: booking.userImageURL,
      category: 'Workshop',
      categoryColor: ColorConstant.watermelonRed,
      categoryIcon: Icons.work,
    );
  }

  Widget _buildMeetingBookingCard(PurchaseMeetingTicketModel booking) {
    return _buildBookingCardTemplate(
      title: booking.meetingName,
      subtitle: booking.meetingLocationName,
      date: booking.meetingTime,
      purchaseDate: booking.purchaseTime,
      price: booking.ticketPrice,
      isFree: booking.isFreeTicket,
      ticketNumber: booking.ticketNumber,
      userName: booking.userName,
      userImage: booking.userImageURL,
      category: 'Meeting',
      categoryColor: ColorConstant.frenchSkyBlue,
      categoryIcon: Icons.meeting_room,
    );
  }

  Widget _buildBookingCardTemplate({
    required String title,
    required String subtitle,
    required DateTime date,
    required DateTime purchaseDate,
    required double price,
    required bool isFree,
    required String ticketNumber,
    required String userName,
    required String userImage,
    required String category,
    required Color categoryColor,
    required IconData categoryIcon,
  }) {
    return GestureDetector(
      onTap: () {
        // Find the booking object based on the parameters
        dynamic booking;
        if (category == 'Event') {
          booking = controller.eventBookings.firstWhere(
            (b) => b.eventName == title && b.ticketNumber == ticketNumber,
            orElse: () => controller.eventBookings.first,
          );
        } else if (category == 'Workshop') {
          booking = controller.workshopBookings.firstWhere(
            (b) => b.workshopName == title && b.ticketNumber == ticketNumber,
            orElse: () => controller.workshopBookings.first,
          );
        } else if (category == 'Meeting') {
          booking = controller.meetingBookings.firstWhere(
            (b) => b.meetingName == title && b.ticketNumber == ticketNumber,
            orElse: () => controller.meetingBookings.first,
          );
        }

        if (booking != null) {
          Get.to(() => AdminBookingDetailPage(booking: booking));
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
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
            // Header with category indicator
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: categoryColor.withOpacity(0.1),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: categoryColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(categoryIcon, color: Colors.white, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          category,
                          style: TextStyle(
                            color: categoryColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                        Text(
                          title,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: isFree ? Colors.green : Colors.orange,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      isFree ? 'FREE' : 'PAID',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Content
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // User info
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 20,
                        backgroundImage:
                            userImage.isNotEmpty
                                ? NetworkImage(userImage)
                                : null,
                        child:
                            userImage.isEmpty
                                ? Text(
                                  userName.isNotEmpty
                                      ? userName[0].toUpperCase()
                                      : 'U',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                )
                                : null,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              userName,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              'Ticket: $ticketNumber',
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Details
                  Row(
                    children: [
                      Expanded(
                        child: _buildDetailItem(
                          Icons.location_on,
                          subtitle,
                          Colors.grey[600]!,
                        ),
                      ),
                      Expanded(
                        child: _buildDetailItem(
                          Icons.calendar_today,
                          DateFormat('MMM dd, yyyy').format(date),
                          Colors.grey[600]!,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  Row(
                    children: [
                      Expanded(
                        child: _buildDetailItem(
                          Icons.access_time,
                          DateFormat('hh:mm a').format(date),
                          Colors.grey[600]!,
                        ),
                      ),
                      Expanded(
                        child: _buildDetailItem(
                          Icons.shopping_cart,
                          DateFormat('MMM dd, yyyy').format(purchaseDate),
                          Colors.grey[600]!,
                        ),
                      ),
                    ],
                  ),

                  if (!isFree) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.attach_money,
                            color: Colors.green,
                            size: 16,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '₹${price.toStringAsFixed(2)}',
                            style: const TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailItem(IconData icon, String text, Color color) {
    return Row(
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            text,
            style: TextStyle(color: color, fontSize: 12),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.history, size: 64, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(
            message,
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }
}
