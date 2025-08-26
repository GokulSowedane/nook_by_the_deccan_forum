import 'package:flutter/material.dart';
import 'package:nook_by_the_deccan_forum/data/models/auth/country.dart';

Widget customDropdownPhoneCodeBuilder(BuildContext context, Country? item) {
  return Container(
    child:
        (item == null)
            ? const Text(
              "+00",
              textAlign: TextAlign.start,
              style: TextStyle(
                fontWeight: FontWeight.normal,
                fontSize: 16,
                color: Color.fromARGB(235, 158, 158, 158),
              ),
            )
            : Text(
              item.dialCode,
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
