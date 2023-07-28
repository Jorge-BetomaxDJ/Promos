// ignore_for_file: prefer_typing_uninitialized_variables

import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../constants.dart';

class Header extends StatelessWidget {
  final String? _title;
  final String? _subtitle;
  final icon;
  const Header(
    this._title,
    this._subtitle,
    this.icon, {
    Key? key,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Container(
        padding: EdgeInsets.only(top: 6.0.h),
        color: kColorHead,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  )
                ]),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: <Widget>[
              Container(
                width: 20.0.w,
                height: 5.0.h,
                padding: EdgeInsets.only(left: 5.0.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(
                      child: IconButton(
                          icon: Icon(
                            Icons.arrow_back,
                            color: kColorWhite,
                            size: 4.0.h,
                          ),
                          onPressed: () => Navigator.pop(context)),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 60.0.w,
                height: 5.0.h,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Text(
                      _title!,
                      style: TextStyle(
                          color: kColorWhite,
                          fontSize: 14.0.sp,
                          fontWeight: FontWeight.bold),
                    ),
                    if (_subtitle != null)
                      Text(
                        _subtitle!,
                        style: TextStyle(
                          color: kColorWhite,
                          fontSize: 6.0.sp,
                        ),
                      )
                  ],
                ),
              ),
              Container(
                width: 20.0.w,
                height: 5.0.h,
                padding: EdgeInsets.only(right: 6.0.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    if (icon != null)
                      Icon(
                        icon,
                        color: kColorWhite,
                        size: 6.0.w,
                      ),
                  ],
                ),
              )
            ])
          ],
        ));
  }
}
