import 'package:flutter/material.dart';

InputDecoration inputDecorationProfessional({
  required String hintText,
  required bool isEnabled,
  required String labelText,
}) {
  return InputDecoration(
    hintText: hintText,
    label: Text(labelText),
    filled: true,
    fillColor: Colors.white,
    errorBorder: OutlineInputBorder(
      borderSide: const BorderSide(width: 0.5, color: Colors.red),
      borderRadius: BorderRadius.circular(10.0),
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(width: 2, color: Color(0xFFf4f4f4)),
      borderRadius: BorderRadius.circular(10.0),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: const BorderSide(width: 2, color: Color(0xFFf4f4f4)),
      borderRadius: BorderRadius.circular(10.0),
    ),
    border: OutlineInputBorder(
      borderSide: const BorderSide(width: 2, color: Color(0xFFf4f4f4)),
      borderRadius: BorderRadius.circular(10.0),
    ),
    enabled: isEnabled,
  );
}
