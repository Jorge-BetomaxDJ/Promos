import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart';
import '../util.dart';

class ParamService {
  Future<String?> getParametro(String token, String clave) async {
    var url = Uri.parse("${Util.URL_BASE}/getParametro?clave=$clave");
    try {
      final response = await get(
        url,
        headers: {
          HttpHeaders.authorizationHeader: token,
          "Content-Type": "text/plain",
        },
      );
      if (response.statusCode == 200) {
        return Util.utf8convert(response.body);
      }
      return null;
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return null;
    }
  }
}
