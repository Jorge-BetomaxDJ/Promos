import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:http/http.dart';
import 'package:intl/intl.dart';
import 'package:promos/src/components/services/exchangeratesapi_service.dart';
import 'package:promos/src/components/services/param_service.dart';
import 'package:sizer/sizer.dart';

import 'entities/cuenta_bancaria.dart';

class Util {
  static const String URL_BASE =
      "http://promos-ruta.online/com.slots.api.ws/wsCashFlow.asmx";
  static const String TOKEN = "9EB6D063FE91";
  //static const String URL_BASE = "https://qa.facturalia-service.com/ApiVolaris/api/rest";
  //static const String URL_BASE = "http://app.remexas.digital/APIPecuniam";
  //static const String URL_BASE = "http://192.168.1.72:8080";
  //static const String API_KEY_CONEKTA = "key_Apdr3taYqLGmxrybwqzwVHg";
  //double COMISION = 1.5;
  //double COMISION_ENVIO = 0.007;
  //int DURACION_SESSION = 1;
  static final storage = new FlutterSecureStorage();
  static final String pangeaPublicKey =
      "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAuOUfBpqmsteyGJJFKYs4alvcTzwOy50E8EWrnQj7EkH7wvgNzVrOVthWzlWSvV4zI+lM5Cf8tJo+3L1tQPdU80h93Hq4sY0utzwtybXdfd8P1c6t1ehDyYQHBuiuSdmStOLFzKqubuP+VWO9oOD8QvvCmYvZquTTiCYYUyz17xope0O8BAJZ5QAJ6+bxC0wTy7U+9oCylHLcsG+DzT0jO9sY1XuLUqZhg5UPmDqSnX4QbFFVDSg9YrCR38IbbeWB8vIt7ht2CCf4crMClmp39CEUHRfMyYZ+X/il90UfTz3qE0Y/jY5P69geazbc5GcH6YPPTH9gaLOBq+FSLIJHjwIDAQAB";
  static final String pangeaPartnerIdentifier = "bitmarcs";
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

  static Future<int> getExchangeDolar() async {
    var dolarValue = 0;
    ExchangeratesapiService exchangeratesapiService =
        new ExchangeratesapiService();
    try {
      Response? response = await exchangeratesapiService.getChangeLocal();
      //print("Estableciendo valor de dolar de: la API");
      dolarValue = response?.body as int;
      return dolarValue;
    } catch (e) {
      return dolarValue;
    }
  }

  static List<DropdownMenuItem<String>> getMeses() {
    List<DropdownMenuItem<String>> items = [];
    List<String> meses = [];
    for (int i = 1; i <= 12; i++) {
      meses.add(i < 10 ? "0" + i.toString() : i.toString());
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
    var now = new DateTime.now();
    var formatter = new DateFormat('yyyy');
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

  static bool hasCuentaInterna(List<CuentaBancaria> cuentas) {
    bool flag = false;
    for (CuentaBancaria cuentaBancaria in cuentas) {
      if (cuentaBancaria.tiposUsoCuenta?.idTipousocuenta == 1) {
        flag = true;
      }
    }
    return flag;
  }

  static String mascaraCuenta(String cuenta) {
    String digi = cuenta.substring(cuenta.length - 4);
    int numDigi = cuenta.length;
    String mascaraCuenta = "";
    switch (numDigi) {
      case 16:
        mascaraCuenta = "**** **** **** " + digi;
        break;
      case 18:
        mascaraCuenta = "** **** **** **** " + digi;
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
      String? _DURACION_SESSION =
          await Util.storage.read(key: "DURACION_SESSION");
      int DURACION_SESSION = int.parse(_DURACION_SESSION!);
      timerr =
          Timer(Duration(minutes: DURACION_SESSION), () => logOutUser(context));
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
    ParamService paramsService = new ParamService();
    try {
      String? response =
          await paramsService.getParametro(token, "DURACION_SESSION_MINUTOS");
      await Util.storage.write(key: "DURACION_SESSION", value: response);
    } catch (e) {
      await Util.storage.write(key: "DURACION_SESSION", value: "1");
    }
  }

  static Future<void> getComisionBitmarcs(String token) async {
    ParamService paramsService = new ParamService();
    try {
      String? response =
          await paramsService.getParametro(token, "BITMARCS_COMISION");
      await Util.storage.write(key: "COMISION", value: response);
    } catch (e) {
      await Util.storage.write(key: "COMISION", value: "0");
    }
  }

  static Future<void> getComiaionBitmarcsEnvio(String token) async {
    ParamService paramsService = new ParamService();
    try {
      String? response =
          await paramsService.getParametro(token, "BITMARCS_COMISION_ENVIO");
      await Util.storage.write(key: "COMISION_ENVIO", value: response);
    } catch (e) {
      await Util.storage.write(key: "COMISION_ENVIO", value: "1");
    }
  }
}
