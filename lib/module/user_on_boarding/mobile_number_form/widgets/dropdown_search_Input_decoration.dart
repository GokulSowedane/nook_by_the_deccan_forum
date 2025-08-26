import 'package:flutter/material.dart';

InputDecoration dropdownSearchInputDecoration() {
  return InputDecoration(
    filled: true,
    fillColor: Colors.white,
    //prefixIcon: Icon(Icons.search),
    hintText: "Where would you like to park?",
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(width: 3, color: Color(0xFFf4f4f4)),
      borderRadius: BorderRadius.circular(10.0),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(width: 3, color: Color(0xFFf4f4f4)),
      borderRadius: BorderRadius.circular(10.0),
    ),
    border: OutlineInputBorder(
      borderSide: BorderSide(width: 3, color: Color(0xFFf4f4f4)),
      borderRadius: BorderRadius.circular(10.0),
    ),
  );
}
