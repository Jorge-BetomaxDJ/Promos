// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:promos/src/constants.dart';
import 'package:sizer/sizer.dart';

class ConfirmDataModel extends StatelessWidget {
  const ConfirmDataModel({Key? key, required this.title, required this.value})
      : super(key: key);
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Container(
        margin: EdgeInsets.only(top: 1.5.h),
        child: Column(
          children: [
            Text(
              title,
              style: TextStyle(
                color: kColorDarkGray,
                fontWeight: FontWeight.bold,
                fontSize: 7.0.sp,
              ),
            ),
          ],
        ),
      ),
      Container(
        margin: EdgeInsets.only(top: 1.0.h),
        child: TextFormField(
          initialValue: value,
          enabled: false,
          style: TextStyle(
              fontSize: 10.0.sp,
              color: kColorDarkBlue,
              fontWeight: FontWeight.bold),
          decoration: InputDecoration(
            contentPadding:
                EdgeInsets.only(left: 3.0.w, top: 0.5.h, bottom: 0.5.h),
            fillColor: kColorWhite,
            filled: true,
          ),
        ),
      )
    ]);
  }
}
