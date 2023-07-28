import 'package:flutter/material.dart';
import 'package:promos/src/constants.dart';
import 'package:promos/src/screens/models/button_green_icon_model.dart';
import 'package:promos/src/screens/models/container_main_model.dart';
import 'package:sizer/sizer.dart';

class ConfirmationScreen extends StatelessWidget {
  const ConfirmationScreen({
    Key? key,
    required this.titleScreen,
    this.titleBodyScreen,
    required this.bodyTitleInformation,
    required this.bodyInformation,
    required this.onPressedFirstButton,
    required this.textFirstButton,
    required this.iconFirstButton,
    required this.onPressedSecondButton,
    required this.textSecondButton,
    required this.iconSecondButton,
  }) : super(key: key);

  final String titleScreen;
  final String? titleBodyScreen;
  final String bodyTitleInformation;
  final String bodyInformation;
  final Function() onPressedFirstButton;
  final String textFirstButton;
  final IconData iconFirstButton;
  final Function() onPressedSecondButton;
  final String textSecondButton;
  final IconData iconSecondButton;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: <Widget>[
          //containerMainModel, you can use the method anyway
          ContainerMainModel(
            titleScreen: titleScreen,
            titleBodyScreen: titleBodyScreen!,
          ),
          Container(
            width: 100.0.w,
            height: 15.0.h,
            margin: EdgeInsets.only(top: 3.5.h, bottom: 4.0.h),
            decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage("assets/images/pulgar_confirmacion.png"),
                  fit: BoxFit.fitHeight),
            ),
          ),
          Container(
            margin: EdgeInsets.only(bottom: 3.0.h, left: 15.0.w, right: 15.0.w),
            child: Text(
              bodyTitleInformation,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11.0.sp,
                color: kColorWhite,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Container(
            margin: EdgeInsets.only(bottom: 4.0.h),
            child: Text(
              bodyInformation,
              style: TextStyle(
                fontSize: 14.0.sp,
                color: kColorWhite,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          ButtonGreenIconModel(
            textButton: textFirstButton,
            iconButton: iconFirstButton,
            onPressedButton: onPressedFirstButton,
          ),
          ButtonGreenIconModel(
            textButton: textSecondButton,
            iconButton: iconSecondButton,
            onPressedButton: onPressedSecondButton,
          ),
        ],
      ),
    );
  }
}
