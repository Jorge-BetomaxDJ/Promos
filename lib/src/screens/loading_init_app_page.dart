// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:promos/src/constants.dart';
import 'package:sizer/sizer.dart';

class LoadingInitAppPage extends StatefulWidget {
  const LoadingInitAppPage({
    Key? key,
  }) : super(key: key);

  @override
  _LoadingInitAppPageState createState() => _LoadingInitAppPageState();
}

class _LoadingInitAppPageState extends State<LoadingInitAppPage> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Container(
          decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage("assets/images/back.png"),
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter)),
        ),
        Container(
          width: 80.0.w,
          decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage("assets/images/logo_remexas2.png"),
                  fit: BoxFit.fitWidth,
                  alignment: Alignment.center)),
        ),
        Container(
          height: 20.0.w,
          width: 20.0.w,
          margin: EdgeInsets.only(top: 40.0.h),
          child: const CircularProgressIndicator(
              strokeWidth: 15,
              valueColor: AlwaysStoppedAnimation<Color>(kColorWhite)),
        )
      ],
    );
  }
}
