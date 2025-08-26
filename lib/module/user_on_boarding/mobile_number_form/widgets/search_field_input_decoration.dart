import 'package:flutter/material.dart';

InputDecoration searchFieldPropsInputDecoration(BuildContext context) {
  return InputDecoration(
    filled: false,
    labelText: "search",
    focusedBorder: OutlineInputBorder(
      borderRadius: const BorderRadius.all(Radius.circular(10.0)),
      borderSide: BorderSide(color: Theme.of(context).primaryColor, width: 4.0),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: const BorderRadius.all(Radius.circular(10.0)),
      // width: 0.0 produces a thin "hairline" border
      borderSide: BorderSide(color: Theme.of(context).primaryColor, width: 2.0),
    ),
  );
}
