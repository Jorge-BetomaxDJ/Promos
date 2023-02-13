import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart';

import '../util.dart';

class SecurityCode {
  Future<Response?> generateCode(int numero, int tipo) async {
    var url = Uri.parse("${Util.URL_BASE}/generarCodigo");
    try {
      final response = await post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(<String, Object>{
          'userTelefono': numero,
          "dataStr": tipo,
        }),
      );

      return response;
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return null;
    }
  }

  Future<Response?> verifyCode(int numero, String codigo, int tipo) async {
    var url = Uri.parse("${Util.URL_BASE}/checkCodigo");
    try {
      final response = await post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(<String, Object>{
          'userTelefono': numero,
          "codigo": codigo,
          "tipo": tipo
        }),
      );

      //print(response.body);
      return response;
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return null;
    }
  }

  Future<Response?> forwardingCode(int telefeno, int tipo) async {
    var url = Uri.parse("${Util.URL_BASE}/reenviarCodigo");
    try {
      final response = await post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(<String, Object>{
          'userTelefono': telefeno,
          "dataStr": tipo.toString(),
        }),
      );
      //print(response.body);
      return response;
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return null;
    }
  }
}
