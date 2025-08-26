import 'package:flutter/material.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';

ButtonStyle elevatedButtonstyle = TextButton.styleFrom(
  backgroundColor: ColorConstant.nookBlue,
  foregroundColor: Colors.white,
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
);

InputDecoration inputDecorationStyle({required String hintText}) {
  return InputDecoration(
    hintText: hintText,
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
  );
}
