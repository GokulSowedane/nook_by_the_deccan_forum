import 'package:flutter/widgets.dart';
import 'package:nook_by_the_deccan_forum/data/models/meetings/meetings_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/meeting_activities/view/meeting_with_ticket_participate_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/meeting_activities/view/meeting_without_ticket_participate_pge.dart';

// ignore: must_be_immutable
class MeetingParticipatePage extends StatefulWidget {
  MeetingsModel meetingModel;
  MeetingParticipatePage({super.key, required this.meetingModel});

  @override
  State<MeetingParticipatePage> createState() => _MeetingParticipatePageState();
}

class _MeetingParticipatePageState extends State<MeetingParticipatePage> {
  String _generateTicketId(String type) {
    // Simple hash: eventID + type, take last 5 digits of hashCode
    final base = widget.meetingModel.meetingID + type;
    final hash = base.hashCode.abs().toString();
    return hash
        .padLeft(5, '0')
        .substring(hash.length >= 5 ? hash.length - 5 : 0);
  }

  @override
  Widget build(BuildContext context) {
    if (widget.meetingModel.meetingWithTicket) {
      return MeetingWithTicketParticipatePage(
        meetingsModel: widget.meetingModel,
      );
    } else {
      return MeetingWithoutTicketParticipatePage(
        meetingsModel: widget.meetingModel,
        price: "0",
        ticketNumber: _generateTicketId("Free"),
        ticketType: "Free",
      );
    }
  }
}
