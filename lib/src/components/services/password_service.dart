import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:promos/src/components/responses/response_generic.dart';
import 'package:http/http.dart';

import '../util.dart';

class PasswordService {
  //
  Future<ResponseGeneric?> savePass(int numero, String pass) async {
    var url = Uri.parse("${Util.URL_BASE}/cambiaPassword");
    try {
      final response = await post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(<String, Object>{
          'userTelefono': numero,
          "dataStr": pass,
        }),
      );
      ResponseGeneric? responseGeneric =
          ResponseGeneric.fromJson(jsonDecode(Util.utf8convert(response.body)));
      return responseGeneric;
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return null;
    }
  }
}
