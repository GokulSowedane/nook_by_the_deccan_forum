import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/event/event_model.dart';
import 'package:nook_by_the_deccan_forum/data/models/user/user_model.dart';

import '../../../../../data/models/purchase_ticket/purchase_event_ticket_model.dart';
import '../../../../../data/repositories/purchase_event_ticket_email_send_service.dart';
import '../../../../../data/repositories/ticket_purchase_qr_code_service.dart';
import '../../../../user/controller/user_profile_controller.dart';

class EventParticipateController extends GetxController {
  final UserProfileController _userProfileController =
      Get.find<UserProfileController>();
  final PurchaseEventTicketEmailSendService emailController =
      PurchaseEventTicketEmailSendService();
  final TicketPurchaseQrCodeService _qrCodeController =
      TicketPurchaseQrCodeService();
  bool isUploading = false;
  Future<void> executeFreeTicketPurchase({
    required String ticketNumber,
    required EventModel eventModel,
    required String ticketCategory,
    required double ticketPrice,
  }) async {
    try {
      final UserProfileModel? userData =
          _userProfileController.userProfile.value;
      if (userData == null) {
        Fluttertoast.showToast(msg: "User data not found.");
        return;
      }
      final String qrCodeUrl = await generateTicketQrcode(
        userID: userData.userUID ?? "",
        ticketNumber: ticketNumber,
      );
      await uploadEventBookingDataToFirebase(
        eventModel: eventModel,
        userModel: userData,
        ticketCategory: ticketCategory,
        ticketNumber: ticketNumber,
        ticketPrice: 0.0,
        qrCodeURL: qrCodeUrl,
        isTicketFree: true,
      );
      // Send purchase success email
      await emailController.purchaseTicketEmail(
        invitationEmail: userData.emailId ?? '',
        eventName: eventModel.eventName,
        eventDate: eventModel.eventDate.toString(),
        eventTime: eventModel.eventTime.toString(),
        qrCodeURL: qrCodeUrl,
        ticketCategory: ticketCategory,
        ticketNumber: ticketNumber,
        userName: "${userData.firstName ?? ''} ${userData.lastName ?? ''}",
      );
      await userParticipationUpdate(userData.userUID ?? "", eventModel);
      Fluttertoast.showToast(
        msg: "Particpation sucessfull.\nPlease check the booking details",
      );
    } catch (e) {
      log(e.toString());
      Fluttertoast.showToast(msg: "An error occurred during ticket purchase.");
    }
  }

  /// Executes the ticket purchase process: generates QR, uploads booking, updates participation.
  Future<void> executeTicketPurchase({
    required String ticketNumber,
    required EventModel eventModel,
    required String ticketCategory,
    required double ticketPrice,
  }) async {
    try {
      final UserProfileModel? userData =
          _userProfileController.userProfile.value;
      if (userData == null) {
        Fluttertoast.showToast(msg: "User data not found.");
        return;
      }
      final String qrCodeUrl = await generateTicketQrcode(
        userID: userData.userUID ?? "",
        ticketNumber: ticketNumber,
      );
      await uploadEventBookingDataToFirebase(
        eventModel: eventModel,
        userModel: userData,
        ticketCategory: ticketCategory,
        ticketNumber: ticketNumber,
        ticketPrice: ticketPrice,
        qrCodeURL: qrCodeUrl,
        isTicketFree: false,
      );
      // Send purchase success email
      await emailController.purchaseTicketEmail(
        invitationEmail: userData.emailId ?? '',
        eventName: eventModel.eventName,
        eventDate: eventModel.eventDate.toString(),
        eventTime: eventModel.eventTime.toString(),
        qrCodeURL: qrCodeUrl,
        ticketCategory: ticketCategory,
        ticketNumber: ticketNumber,
        userName: "${userData.firstName ?? ''} ${userData.lastName ?? ''}",
      );
      await userParticipationUpdate(userData.userUID ?? "", eventModel);
      Fluttertoast.showToast(
        msg: "Particpation sucessfull.\nPlease check the booking details",
      );
    } catch (e) {
      log(e.toString());
      Fluttertoast.showToast(msg: "An error occurred during ticket purchase.");
    }
  }

  /// Updates the participant list for the event in Firestore.
  Future<void> userParticipationUpdate(
    String userUid,
    EventModel eventModel,
  ) async {
    try {
      await FirebaseFirestore.instance
          .collection('nook')
          .doc(eventModel.nookID)
          .collection('events')
          .doc(eventModel.eventID)
          .update({
            "participantList": FieldValue.arrayUnion([userUid]),
          });
    } on FirebaseException catch (e) {
      Fluttertoast.showToast(msg: e.message.toString());
    } catch (e) {
      Fluttertoast.showToast(
        msg: "An error occurred while updating participation.",
      );
    }
  }

  /// Generates a QR code for the ticket and uploads it, returning the URL.
  Future<String> generateTicketQrcode({
    required String userID,
    required String ticketNumber,
  }) async {
    try {
      final qrCodeUrl = await _qrCodeController.generateQRCodeAndUpload(
        eventTicketID: ticketNumber,
        userUID: userID,
      );
      return qrCodeUrl;
    } catch (e) {
      Fluttertoast.showToast(msg: "Error occurred during creating QR Code");
      return "";
    }
  }

  /// Uploads the event booking data to Firestore.
  Future<void> uploadEventBookingDataToFirebase({
    required EventModel eventModel,
    required bool isTicketFree,
    required UserProfileModel userModel,
    required String ticketCategory,
    required String ticketNumber,
    required double ticketPrice,
    required String qrCodeURL,
  }) async {
    try {
      final firebaseModel =
          FirebaseFirestore.instance
              .collection("nook")
              .doc(eventModel.nookID)
              .collection("eventBooking")
              .doc();
      final purchaseTicket = PurchaseEventTicketModel(
        ///userdata
        docID: firebaseModel.id,
        userUID: userModel.userUID ?? "",
        userName: "${userModel.firstName} ${userModel.lastName}",
        userPhoneNumber: userModel.phoneNumber ?? "",
        userImageURL: userModel.userImageURL ?? "",
        userEmail: userModel.emailId ?? "",
        /////////event data
        eventID: eventModel.eventID,
        eventImageURL: eventModel.eventImageUrl,
        eventName: eventModel.eventName,
        eventDiscription: eventModel.eventDescription,
        eventLocationLatitude: eventModel.eventLocationLatitude,
        eventLocationLongitude: eventModel.eventLocationLongitude,
        eventLocationName: eventModel.eventLocation,
        eventTime: eventModel.eventTime,
        eventCategory: eventModel.eventCategory,
        ////purchase data
        paymentMethod: "",
        transactionID: "",
        paymentStatus: "completed",
        ticketCategory: ticketCategory,
        ticketNumber: ticketNumber,
        ticketPrice: ticketPrice,
        isFreeTicket: isTicketFree,
        purchaseTime: DateTime.now(),

        ticketQrCodeURL: qrCodeURL,
        isTicketUsed: false,
        nookID: eventModel.nookID,
      );

      await firebaseModel.set(purchaseTicket.toMap());
    } on FirebaseException catch (e) {
      Fluttertoast.showToast(msg: e.message.toString());
    } catch (e) {
      Fluttertoast.showToast(
        msg: "An error occurred while uploading booking data.",
      );
    }
  }
}
