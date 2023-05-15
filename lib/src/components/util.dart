// ignore_for_file: constant_identifier_names, use_build_context_synchronously

import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:promos/src/components/services/param_service.dart';
import 'package:sizer/sizer.dart';

class Util {
  //static const String URL_BASE = "https://promos-ruta.online/com.slots.api.ws/wsCashFlow.asmx";
  //static const String TOKEN = "9EB6D063FE91";
  static const String URL_BASE = "http://52.36.32.130:8010/com.slots.api.ws/wsCashFlow.asmx";
  static const String TOKEN = "6C2F8ACFA095";

  static const storage = FlutterSecureStorage();
  static Timer? timerr;

  static String utf8convert(String text) {
    List<int> bytes = text.toString().codeUnits;
    return utf8.decode(bytes);
  }

  static Future<void> showServiceNotAvailable(BuildContext context) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Servicio no disponible',
              style: TextStyle(fontSize: 14.0.sp), textAlign: TextAlign.center),
          content: SingleChildScrollView(
              child: Text("Por favor intente más tarde",
                  style: TextStyle(fontSize: 11.0.sp),
                  textAlign: TextAlign.center)),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text("Aceptar", style: TextStyle(fontSize: 12.0.sp)),
            ),
          ],
        );
      },
    );
  }

  static Future<void> showAlertDialog(
      BuildContext context, String title, String message) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title,
              style: TextStyle(fontSize: 14.0.sp), textAlign: TextAlign.center),
          content: SingleChildScrollView(
              child: Text(message,
                  style: TextStyle(fontSize: 11.0.sp),
                  textAlign: TextAlign.center)),
          actions: <Widget>[
            TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text("Aceptar", style: TextStyle(fontSize: 12.0.sp))),
          ],
        );
      },
    );
  }

  static List<DropdownMenuItem<String>> getMeses() {
    List<DropdownMenuItem<String>> items = [];
    List<String> meses = [];
    for (int i = 1; i <= 12; i++) {
      meses.add(i < 10 ? "0$i" : i.toString());
    }
    for (String mes in meses) {
      items.add(DropdownMenuItem(value: mes, child: Text(mes)));
    }
    return items;
  }

  static List<DropdownMenuItem<String>> getGeneros() {
    List<DropdownMenuItem<String>> items = [];
    List<String> generos = [];
    generos.add("Femenino");
    generos.add("Masculino");
    for (String genero in generos) {
      items.add(DropdownMenuItem(value: genero, child: Text(genero)));
    }
    return items;
  }

  static List<DropdownMenuItem<String>> getAnios() {
    List<DropdownMenuItem<String>> items = [];
    var now = DateTime.now();
    var formatter = DateFormat('yyyy');
    String anio = formatter.format(now);
    int anioInt = int.parse(anio);
    List<String> anios = [];
    for (int i = anioInt; i <= anioInt + 10; i++) {
      anios.add(i.toString());
    }
    for (String anio in anios) {
      items.add(DropdownMenuItem(value: anio, child: Text(anio)));
    }
    return items;
  }

  static List<DropdownMenuItem<String>> getCodigos() {
    List<DropdownMenuItem<String>> items = [];
    List<String> codigos = [];
    codigos.add("1");
    codigos.add("52");
    for (String codigo in codigos) {
      items.add(DropdownMenuItem(value: codigo, child: Text(codigo)));
    }
    return items;
  }

  static String getFechaFormatted(String fecha) {
    DateTime date = DateTime.parse(fecha);
    String formattedDate = DateFormat('dd-MM-yyyy hh:mm:ss aa').format(date);
    return formattedDate;
  }

  static String numberFormatDoubleToString(double x) {
    List<String> parts = x.toString().split('.');
    RegExp re = RegExp(r'\B(?=(\d{3})+(?!\d))');

    parts[0] = parts[0].replaceAll(re, ',');
    if (parts.length == 1) {
      parts.add('00');
    } else {
      parts[1] = parts[1].padRight(2, '0').substring(0, 2);
    }
    return parts.join('.');
  }

  static String mascaraCuenta(String cuenta) {
    String digi = cuenta.substring(cuenta.length - 4);
    int numDigi = cuenta.length;
    String mascaraCuenta = "";
    switch (numDigi) {
      case 16:
        mascaraCuenta = "**** **** **** $digi";
        break;
      case 18:
        mascaraCuenta = "** **** **** **** $digi";
        break;
    }
    return mascaraCuenta;
  }

  static IconData? getIconTipoTarjeta(int tipo) {
    switch (tipo) {
      case 1:
        return FontAwesomeIcons.ccVisa;
      case 2:
        return FontAwesomeIcons.ccMastercard;
      case 3:
        return FontAwesomeIcons.ccAmex;
    }
    return null;
  }

  static Future<void> initializeTimer(BuildContext context) async {
    //print('_initializeTimer');
    if (timerr != null) {
      timerr?.cancel();
    }
    String? miInitSession = await Util.storage.read(key: "miInitSession");
    //print("Mi session: ----------------------------------------------");
    //print(miInitSession);
    if (miInitSession == "true") {
      //print('_initializeTimer Inicia contador');
      String? duracionSession =
          await Util.storage.read(key: "DURACION_SESSION");
      int duracionSessionI = int.parse(duracionSession!);
      timerr =
          Timer(Duration(minutes: duracionSessionI), () => logOutUser(context));
    }
  }

  static Future<void> logOutUser(BuildContext context) async {
    //print('_logOutUserTimer');
    timerr?.cancel();
    timerr = null;

    await Util.storage.write(key: "miInitSession", value: "false");
    Navigator.of(context)
        .pushNamedAndRemoveUntil('/', (Route<dynamic> route) => false);
    showAlertDialog(context, "Cierre de session",
        "Se ha cerrado su session por inactividad");
  }

  static Future<void> cerrarSession(BuildContext context) async {
    await Util.storage.write(key: "miInitSession", value: "false");
    Navigator.of(context)
        .pushNamedAndRemoveUntil('/', (Route<dynamic> route) => false);
  }

  static Future<void> getDuracionSession(String token) async {
    ParamService paramsService = ParamService();
    try {
      String? response =
          await paramsService.getParametro(token, "DURACION_SESSION_MINUTOS");
      await Util.storage.write(key: "DURACION_SESSION", value: response);
    } catch (e) {
      await Util.storage.write(key: "DURACION_SESSION", value: "1");
    }
  }

  static Future<void> getComisionBitmarcs(String token) async {
    ParamService paramsService = ParamService();
    try {
      String? response =
          await paramsService.getParametro(token, "BITMARCS_COMISION");
      await Util.storage.write(key: "COMISION", value: response);
    } catch (e) {
      await Util.storage.write(key: "COMISION", value: "0");
    }
  }

  static Future<void> getComiaionBitmarcsEnvio(String token) async {
    ParamService paramsService = ParamService();
    try {
      String? response =
          await paramsService.getParametro(token, "BITMARCS_COMISION_ENVIO");
      await Util.storage.write(key: "COMISION_ENVIO", value: response);
    } catch (e) {
      await Util.storage.write(key: "COMISION_ENVIO", value: "1");
    }
  }
}
