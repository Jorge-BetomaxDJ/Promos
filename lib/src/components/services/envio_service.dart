import 'dart:convert';
import 'dart:io';

import 'package:promos/src/components/entities/envio.dart';
import 'package:http/http.dart';
import 'package:promos/src/components/requests/transferencia_request.dart';

import '../util.dart';

class EnvioService {
  Future<Response?> send(String token, Envio envio, String tokenConekta) async {
    var url = Uri.parse(Util.URL_BASE + "/envios/agregar");
    try {
      final response = await post(url,
          headers: {
            HttpHeaders.authorizationHeader: token,
            "Content-Type": "application/json",
            "tokenCard": tokenConekta
          },
          body: jsonEncode(envio));

      if (response.statusCode == 200) {
        return response;
      } else {
        return null;
      }
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<Response?> transferir(
      String token, TransferenciaRequest transferenciaRequest) async {
    var url = Uri.parse(Util.URL_BASE + "/envios/transferir");
    try {
      final response = await post(url,
          headers: {
            HttpHeaders.authorizationHeader: token,
            "Content-Type": "application/json"
          },
          body: jsonEncode(transferenciaRequest));

      if (response.statusCode == 200) {
        return response;
      } else {
        return null;
      }
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<Response?> getList(String token) async {
    var url = Uri.parse(Util.URL_BASE + "/consultaFacturas");
    try {
      final response = await post(url,
          headers: {"Content-Type": "application/json"},
          body: jsonEncode(
              {"token": token, "paginaInicial": 0, "paginaFinal": 10}));
      print(response.statusCode);
      return response;
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<Response?> getEnvios(String token) async {
    var url = Uri.parse(Util.URL_BASE + "/envios/getEnvios");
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

  Future<Response?> getCuota(String token, Object quoteRequest) async {
    var url = Uri.parse(Util.URL_BASE + "/envios/crearCotizacion");
    print(quoteRequest);
    try {
      final response = await post(url,
          headers: {
            HttpHeaders.authorizationHeader: token,
            "Content-Type": "application/json"
          },
          body: jsonEncode(quoteRequest));

      return response.statusCode == 200 ? response : null;
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<Response?> getTransferenciaPangea(String token, String folio) async {
    var url = Uri.parse(Util.URL_BASE + "/envios/getTransferenciaPangea");
    print(folio);
    try {
      final response = await post(url,
          headers: {
            HttpHeaders.authorizationHeader: token,
            "Content-Type": "text/plain"
          },
          body: folio);

      return response.statusCode == 200 ? response : null;
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<String?> getReciboPangea(
      String token, String idTransferencia, String len) async {
    var url = Uri.parse(Util.URL_BASE + "/envios/getReciboPangea");
    try {
      final response = await get(
        url,
        headers: {
          HttpHeaders.authorizationHeader: token,
          "Content-Type": "text/plain",
          "idTransferencia": idTransferencia,
          "idioma": len
        },
      );
      if (response.statusCode == 200) {
        return Util.utf8convert(response.body);
      }
      return null;
    } catch (e) {
      print(e);
      return null;
    }
  }
}
