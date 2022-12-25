import 'dart:convert';
import 'dart:io';
import 'package:promos/src/components/entities/beneficiario.dart';
import 'package:promos/src/components/entities/cuenta_bancaria.dart';
import 'package:promos/src/components/requests/cuenta_bancaria_request.dart';
import 'package:promos/src/components/responses/response_generic.dart';
import 'package:http/http.dart';

import '../util.dart';

class CuentaBancariaService {
  Future<ResponseGeneric?> create(
      CuentaBancariaRequest cuentaBancaria, String token) async {
    var url = Uri.parse(Util.URL_BASE + "/cuentas/guardarCliente");
    try {
      final response = await post(url,
          headers: {
            HttpHeaders.authorizationHeader: token,
            "Content-Type": "application/json"
          },
          body: jsonEncode(cuentaBancaria));
      ResponseGeneric? responseGeneric =
          ResponseGeneric.fromJson(jsonDecode(Util.utf8convert(response.body)));

      return responseGeneric;
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<Response?> getList(String token) async {
    var url = Uri.parse(Util.URL_BASE + "/cuentas/getCuentasCliente");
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

  Future<ResponseGeneric?> delete(
      CuentaBancaria cuentaBancaria, String token) async {
    var url = Uri.parse(Util.URL_BASE + "/cuentas/eliminar");
    try {
      final response = await post(url,
          headers: {
            HttpHeaders.authorizationHeader: token,
            "Content-Type": "application/json"
          },
          body: jsonEncode(cuentaBancaria));

      ResponseGeneric? responseGeneric =
          ResponseGeneric.fromJson(jsonDecode(Util.utf8convert(response.body)));
      return responseGeneric;
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<ResponseGeneric?> createToBeneficiario(
      CuentaBancariaRequest cuentaBancaria, String token) async {
    var url = Uri.parse(Util.URL_BASE + "/cuentas/guardarBeneficiario");
    try {
      final response = await post(url,
          headers: {
            HttpHeaders.authorizationHeader: token,
            "Content-Type": "application/json"
          },
          body: jsonEncode(cuentaBancaria));
      ResponseGeneric? responseGeneric =
          ResponseGeneric.fromJson(jsonDecode(Util.utf8convert(response.body)));

      return responseGeneric;
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<Response?> getListFromBeneficiario(
      String token, Beneficiario? beneficiario) async {
    var url = Uri.parse(Util.URL_BASE + "/cuentas/getCuentasBeneficiario");
    try {
      final response = await post(url,
          headers: {
            HttpHeaders.authorizationHeader: token,
            "Content-Type": "application/json"
          },
          body: jsonEncode(beneficiario));

      return response;
    } catch (e) {
      print(e);
      return null;
    }
  }
}
