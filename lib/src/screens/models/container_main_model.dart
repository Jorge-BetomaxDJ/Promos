// ignore_for_file: unnecessary_null_comparison

import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

/*
* Esta clase es para crear el recuadro gris de forma dinamica, solo hay
* que llamar a la clase y pasarle los datos solicitados, en este caso:
* 1.- título
* 2.- Descripción (Es el texto que aparece abajo del nombre principal)
* Para referencia Se tiene la pantalla 06_03_Tarjetas_confirmación
* mayor referencia es la parte donde dice Alta cuenta bancaria y Registra
* aquí los datos de la cuenta nueva (Recuadro gris).
* */

class ContainerMainModel extends StatelessWidget {
  const ContainerMainModel({
    Key? key,
    required this.titleScreen,
    required this.titleBodyScreen,
  }) : super(key: key);

  final String titleScreen;
  final String titleBodyScreen;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xffc5cee0),
      width: 100.0.w,
      height: 8.5.h,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            titleScreen,
            style: TextStyle(
                fontSize: 18.0.sp,
                color: const Color(0xff222b45),
                fontWeight: FontWeight.bold),
          ),
          Text(
            titleBodyScreen,
            style: TextStyle(
                fontSize: titleBodyScreen == null ? 0.0.sp : 9.0.sp,
                color: const Color(0xff222b45),
                fontWeight: FontWeight.bold),
          )
        ],
      ),
    );
  }
}
