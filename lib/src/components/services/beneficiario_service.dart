import 'dart:convert';
import 'dart:io';

import 'package:promos/src/components/entities/beneficiario.dart';
import 'package:promos/src/components/entities/beneficiario_register.dart';
import 'package:promos/src/components/responses/response_generic.dart';
import 'package:http/http.dart';

import '../util.dart';

class BeneficiarioService {
  Future<Response?> create(
      BeneficiarioRegister beneficiarioRegister, String token) async {
    var url = Uri.parse(Util.URL_BASE + "/beneficiarios/guardar");
    try {
      final response = await post(url,
          headers: {
            HttpHeaders.authorizationHeader: token,
            "Content-Type": "application/json"
          },
          body: jsonEncode(beneficiarioRegister));

      return response;
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<Response?> getList(String token) async {
    var url = Uri.parse(Util.URL_BASE + "/beneficiarios/getBeneficiarios");
    try {
      final response = await post(url, headers: {
        HttpHeaders.authorizationHeader: token,
      });

      return response;
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<ResponseGeneric?> delete(int idBeneficiario, String token) async {
    final String url = Util.URL_BASE + "/beneficiarios/eliminar";
    try {
      var request = MultipartRequest("POST", Uri.parse(url));
      request.fields["idBeneficiario"] = idBeneficiario.toString();
      request.headers[HttpHeaders.authorizationHeader] = token;
      final response = await request.send();

      final respStr = await response.stream.bytesToString();
      ResponseGeneric? responseGeneric =
          ResponseGeneric.fromJson(jsonDecode(Util.utf8convert(respStr)));

      return responseGeneric;
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<ResponseGeneric?> edit(Beneficiario beneficiario, String token) async {
    var url = Uri.parse(Util.URL_BASE + "/beneficiarios/editar");
    try {
      final response = await post(url,
          headers: {
            HttpHeaders.authorizationHeader: token,
            "Content-Type": "application/json"
          },
          body: jsonEncode(beneficiario));

      ResponseGeneric? responseGeneric =
          ResponseGeneric.fromJson(jsonDecode(Util.utf8convert(response.body)));

      return responseGeneric;
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<String?> searchByINE(String folioIne, String token) async {
    final String url = Util.URL_BASE + "/beneficiarios/buscar";
    try {
      var request = MultipartRequest("POST", Uri.parse(url));
      request.fields["folioIne"] = folioIne;
      request.headers[HttpHeaders.authorizationHeader] = token;
      final response = await request.send();

      final respStr = await response.stream.bytesToString();

      return respStr;
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<ResponseGeneric?> assign(
      Beneficiario beneficiario, String token) async {
    var url = Uri.parse(Util.URL_BASE + "/beneficiarios/asignar");
    try {
      final response = await post(url,
          headers: {
            HttpHeaders.authorizationHeader: token,
            "Content-Type": "application/json"
          },
          body: jsonEncode(beneficiario));

      ResponseGeneric? responseGeneric =
          ResponseGeneric.fromJson(jsonDecode(Util.utf8convert(response.body)));

      return responseGeneric;
    } catch (e) {
      print(e);
      return null;
    }
  }
}
