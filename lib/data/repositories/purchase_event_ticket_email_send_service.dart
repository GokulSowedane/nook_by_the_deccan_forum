import 'dart:developer';

// ignore: library_prefixes
import 'package:emailjs/emailjs.dart' as EmailJS;
import 'package:emailjs/emailjs.dart';
import 'package:intl/intl.dart';

class PurchaseEventTicketEmailSendService {
  purchaseTicketEmail({
    required String invitationEmail,
    required String eventName,
    required String eventDate,
    required String eventTime,
    required String qrCodeURL,
    required String ticketCategory,
    required String ticketNumber,
    required String userName,
  }) async {
    try {
      await EmailJS.send(
        'service_f7kzxvf',
        'template_ji46klg',
        {
          'event_name': eventName,
          'user_name': userName,
          'event_date': eventDate,
          'event_time': eventTime,
          'ticket_number': ticketNumber,
          'ticket_category': ticketCategory,
          'ticket_booking_time':
              "${DateFormat.yMMMd().format(DateTime.now())} at ${(DateFormat.jm().format(DateTime.now()))}",
          'qr_code_url': qrCodeURL,
          'to_email': invitationEmail,
        },
        const Options(
          publicKey: 'VgdPEYbVUZseG1JA3',
          privateKey: 'Fl4I_y4I5vrQwPgYiCKq2',
        ),
      );
      log('SUCCESS!');
    } catch (error) {
      if (error is EmailJSResponseStatus) {
        log('ERROR... ${error.status}: ${error.text}');
      }
      log(error.toString());
    }
  }
}
