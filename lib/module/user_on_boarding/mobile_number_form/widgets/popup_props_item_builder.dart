import 'package:flutter/material.dart';
import 'package:nook_by_the_deccan_forum/data/models/auth/country.dart';

Widget popupPropsItemBuilder(
  BuildContext context,
  Country? item,
  bool isSelected,
) {
  return Padding(
    padding: const EdgeInsets.all(16.0),
    child: Text(
      "${item!.dialCode} ${item.name}",
      textAlign: TextAlign.left,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontWeight: FontWeight.normal,
        fontSize: 16,
        color: Theme.of(context).textTheme.bodyLarge!.color,
      ),
    ),
  );
}
