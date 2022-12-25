import 'package:flutter/material.dart';
import 'package:promos/src/screens/header.dart';
import 'package:sizer/sizer.dart';

/*
* Esta clase es para crear el appBar de forma dinamica, solo hay
* que llamar a la clase y pasarle los datos solicitados, en este caso:
* 1.- título
* 2.- Descripción (Es el texto que aparece abajo del nombre principal del appBar)
* 3.- Icono
* */

class AppBarModel extends StatelessWidget implements PreferredSizeWidget {
  AppBarModel({
    required this.title,
    required this.description,
    required this.iconAppBar,
  });

  final String title;
  final String description;
  final IconData iconAppBar;

  @override
  Size get preferredSize => new Size.fromHeight(20.0.h);

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: preferredSize,
      child: Header(title, description, iconAppBar),
    );
  }
}
