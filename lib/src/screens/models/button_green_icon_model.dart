import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../constants.dart';

/*
* Esta clase es para crear los botones que tienen un icono del lado derecho de forma dinamica, solo hay
* que llamar a la clase y pasarle los datos solicitados, en este caso:
* 1.- texto del botón
* 2.- icono
* 3.- función a realizar
* Ejemplo del botón vease en zeplin 06_03_Tarjetas_Confirmacion
* Para mayor referencia, pantalla en donde sale el pulgar gigante.
* */

class ButtonGreenIconModel extends StatelessWidget {
  const ButtonGreenIconModel({
    Key? key,
    required this.textButton,
    required this.iconButton,
    required this.onPressedButton,
  }) : super(key: key);

  final String textButton;
  final IconData iconButton;
  final Function() onPressedButton;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 8.0.w, right: 8.0.w, top: 2.0.h),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.only(
              top: 1.0.h, bottom: 1.0.h, left: 6.6.w, right: 6.6.w),
          backgroundColor: kColorGreenButton,
        ),
        onPressed: onPressedButton,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Text(
              textButton,
              style: TextStyle(
                  fontSize: 10.0.sp,
                  fontWeight: FontWeight.bold,
                  color: kColorWhite),
            ),
            Icon(
              iconButton,
              size: 7.0.w,
            ),
          ],
        ),
      ),
    );
  }
}
