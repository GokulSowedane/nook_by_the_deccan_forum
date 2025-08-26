import 'package:flutter/services.dart';

class NoLeadingZeroInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.startsWith('0')) {
      return oldValue; // Disallow leading zero
    }
    return newValue; // Accept other input
  }
}
