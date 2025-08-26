import 'package:flutter/widgets.dart';
import 'package:nook_by_the_deccan_forum/data/models/workshop/workshop_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/workhop_activities/view/workshop_with_ticket_participate_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/workhop_activities/view/workshop_without_ticket_participate_pge.dart';

// ignore: must_be_immutable
class WorkshopParticipatePage extends StatefulWidget {
  WorkshopModel workshopModel;
  WorkshopParticipatePage({super.key, required this.workshopModel});

  @override
  State<WorkshopParticipatePage> createState() =>
      _WorkshopParticipatePageState();
}

class _WorkshopParticipatePageState extends State<WorkshopParticipatePage> {
  String _generateTicketId(String type) {
    // Simple hash: eventID + type, take last 5 digits of hashCode
    final base = widget.workshopModel.workshopID + type;
    final hash = base.hashCode.abs().toString();
    return hash
        .padLeft(5, '0')
        .substring(hash.length >= 5 ? hash.length - 5 : 0);
  }

  @override
  Widget build(BuildContext context) {
    if (widget.workshopModel.workshopWithTicket) {
      return WorkshopWithTicketParticipatePage(
        workshopModel: widget.workshopModel,
      );
    } else {
      return WorkshopWithoutTicketParticipatePage(
        workshopModel: widget.workshopModel,
        price: "0",
        ticketNumber: _generateTicketId("Free"),
        ticketType: "Free",
      );
    }
  }
}
