import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../constants.dart';

class ButtonGreenModel extends StatelessWidget {
  const ButtonGreenModel(
      {Key? key,
      required this.textButton,
      required this.onPressedButton,
      required this.loading})
      : super(key: key);

  final String textButton;
  final Function() onPressedButton;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 8.0.w, right: 8.0.w, top: 1.0.h),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.only(
              top: 1.5.h, bottom: 1.5.h, left: 6.6.w, right: 6.6.w),
          backgroundColor: kColorGreenButton,
        ),
        onPressed: onPressedButton,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              textButton,
              style: TextStyle(
                  fontSize: 8.0.sp,
                  fontWeight: FontWeight.bold,
                  color: kColorWhite),
            ),
            if (loading)
              Container(
                height: 20,
                width: 20,
                margin: const EdgeInsets.only(left: 20),
                child: const CircularProgressIndicator(
                    valueColor:
                        AlwaysStoppedAnimation<Color>(kColorGreenButton)),
              )
          ],
        ),
      ),
    );
  }
}
