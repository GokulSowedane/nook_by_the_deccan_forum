import 'dart:developer';
import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:qr_flutter/qr_flutter.dart';

class TicketPurchaseQrCodeService {
  Future<String> generateQRCodeAndUpload({
    required String eventTicketID,
    required String userUID,
  }) async {
    try {
      // Create QR Code
      final qrValidationResult = QrValidator.validate(
        data: eventTicketID,
        version: QrVersions.auto,
        errorCorrectionLevel: QrErrorCorrectLevel.H,
      );

      if (qrValidationResult.status != QrValidationStatus.valid) {
        throw Exception("Invalid QR Code data");
      }

      final qrCodePainter = QrPainter.withQr(
        qr: qrValidationResult.qrCode!,
        // ignore: deprecated_member_use
        emptyColor: Colors.white,
        gapless: true,
      );

      // Get directory to save image
      final directory = await getTemporaryDirectory();
      final qrCodePath = "${directory.path}/$eventTicketID.png";
      final file = File(qrCodePath);

      final picData = await qrCodePainter.toImageData(300);
      final bytes = picData!.buffer.asUint8List();

      await file.writeAsBytes(bytes);

      // Upload to Firebase Storage
      final ref = FirebaseStorage.instance.ref().child(
        "qrcodes/$userUID-$eventTicketID.png",
      );
      final uploadTask = await ref.putFile(file);

      // Get Download URL
      final downloadURL = await uploadTask.ref.getDownloadURL();
      return downloadURL;
    } catch (e) {
      log("Error generating QR Code: $e");
      return "";
    }
  }
}
