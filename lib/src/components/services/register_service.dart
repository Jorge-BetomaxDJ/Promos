import 'package:promos/src/components/entities/cliente_register.dart';
import 'package:promos/src/components/responses/response_generic.dart';
import 'package:http/http.dart';
import 'dart:convert';

import '../util.dart';

class RegisterService {
  Future<ResponseGeneric?> register(ClienteRegister cliente) async {
    var url = Uri.parse(Util.URL_BASE + "/register");
    try {
      final response = await post(url,
          headers: {"Content-Type": "application/json"},
          body: jsonEncode(cliente));

      ResponseGeneric? responseGeneric =
          ResponseGeneric.fromJson(jsonDecode(Util.utf8convert(response.body)));

      return responseGeneric;
    } catch (e) {
      print(e);
      return null;
    }
  }
}
