// ignore: must_be_immutable
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/routes/app_routes.dart';

import '../../../../core/constants/colors.dart';

class AddNewFeedWidget extends StatelessWidget {
  const AddNewFeedWidget({super.key, required this.sizeW});

  final double sizeW;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              height: 50,
              width: sizeW * 0.62,
              child: TextFormField(
                onTap: () {
                  Get.toNamed(AppRoutes.socialFeedsUploadPage);
                },
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.next,
                validator: (value) {
                  if (value == null || value.isEmpty) {}
                  return null;
                },
                decoration: InputDecoration(
                  hintText: "Share your thoughts...",
                  filled: true,
                  fillColor: Colors.white,
                  errorBorder: OutlineInputBorder(
                    borderSide: BorderSide(width: 3, color: Colors.blue),
                    borderRadius: BorderRadius.circular(20.0),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(width: 3, color: Color(0xFFf4f4f4)),
                    borderRadius: BorderRadius.circular(20.0),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(width: 3, color: Color(0xFFf4f4f4)),
                    borderRadius: BorderRadius.circular(20.0),
                  ),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(width: 3, color: Color(0xFFf4f4f4)),
                    borderRadius: BorderRadius.circular(20.0),
                  ),
                ),
              ),
            ),
            ElevatedButton.icon(
              icon: Icon(Icons.add),
              onPressed: () {
                // Navigator.push(
                //     context,
                //     MaterialPageRoute(
                //         builder: (context) => AddNewFeedPage(
                //               nookID: nookID,
                //             )));
                Get.toNamed(AppRoutes.socialFeedsUploadPage);
              },
              style: TextButton.styleFrom(
                backgroundColor: ColorConstant.nookBlue,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              label: Text("Post"),
            ),
          ],
        ),
      ),
    );
  }
}
