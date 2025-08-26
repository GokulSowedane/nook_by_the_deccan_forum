import 'package:flutter/material.dart';
import 'package:nook_by_the_deccan_forum/data/models/event/event_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/event_activities/view/event_with_ticket_participate_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/event_activities/view/event_without_ticket_participate_page.dart';

// ignore: must_be_immutable
class EventParicipatePage extends StatefulWidget {
  EventModel eventModel;
  EventParicipatePage({super.key, required this.eventModel});

  @override
  State<EventParicipatePage> createState() => _EventParicipatePageState();
}

class _EventParicipatePageState extends State<EventParicipatePage> {
  String _generateTicketId(String type) {
    // Simple hash: eventID + type, take last 5 digits of hashCode
    final base = widget.eventModel.eventID + type;
    final hash = base.hashCode.abs().toString();
    return hash
        .padLeft(5, '0')
        .substring(hash.length >= 5 ? hash.length - 5 : 0);
  }

  @override
  Widget build(BuildContext context) {
    if (widget.eventModel.eventWithTicket) {
      return EventWithTicketParticipatePage(eventModel: widget.eventModel);
    } else {
      return EventWithoutTicketParticipatePage(
        eventModel: widget.eventModel,
        price: "0",
        ticketNumber: _generateTicketId("Free"),
        ticketType: "Free",
      );
    }
  }
}
