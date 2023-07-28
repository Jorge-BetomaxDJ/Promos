import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sizer/sizer.dart';

import '../../constants.dart';

class ButtonGreenIconHomeModel extends StatelessWidget {
  const ButtonGreenIconHomeModel({
    Key? key,
    required this.textButton,
    required this.iconButton,
    required this.onPressedButton,
    required this.color1,
    required this.color2,
  }) : super(key: key);

  final String textButton;
  final String iconButton;
  final Function() onPressedButton;
  final Color color1;
  final Color color2;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomRight,
          end: Alignment.topLeft,
          colors: <Color>[color1, color2],
        ),
      ),
      margin:
          EdgeInsets.only(left: 8.0.w, right: 8.0.w, bottom: 2.0.h, top: 2.0.h),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.only(
              top: 5.0.h, bottom: 5.0.h, left: 6.6.w, right: 6.6.w),
          backgroundColor: Colors.transparent,
        ),
        onPressed: onPressedButton,
        child: Row(
          //mainAxisAlignment: MainAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: <Widget>[
            SvgPicture.asset(iconButton, width: 10.w),
            Text(
              textButton,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.bold,
                color: kColorWhite,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
