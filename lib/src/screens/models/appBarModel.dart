// ignore_for_file: file_names, must_be_immutable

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
    Key? key,
    this.title,
    this.description,
    this.iconAppBar,
  }) : super(key: key);

  late String? title;
  late String? description;
  late IconData? iconAppBar;

  @override
  Size get preferredSize => Size.fromHeight(20.0.h);

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: preferredSize,
      child: Header(title, description, iconAppBar),
    );
  }
}
