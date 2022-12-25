import 'dart:convert';
import 'package:promos/src/components/entities/banco.dart';
import 'package:promos/src/components/entities/entidad_federativa.dart';
import 'package:promos/src/components/entities/municipio.dart';
import 'package:promos/src/components/entities/ocupacion.dart';
import 'package:promos/src/components/entities/organizacion.dart';
import 'package:promos/src/components/entities/tipo_tarjeta.dart';
import 'package:promos/src/components/util.dart';
import 'package:http/http.dart';
import '../entities/type_document.dart';

class CatalogosService {
  Future<List<TypeDocument?>?> getTypeDocuments() async {
    var url = Uri.parse(Util.URL_BASE + "/catalogos/getTipoDocumento");
    try {
      final response = await get(url);
      if (response.statusCode == 200) {
        //print(Util.utf8convert(response.body));
        var typeDocumentsObjsJson =
            jsonDecode(Util.utf8convert(response.body)) as List;
        List<TypeDocument?> typeDocumentsObject = typeDocumentsObjsJson
            .map((json) => TypeDocument.fromJson(json))
            .toList();
        return typeDocumentsObject;
      } else {
        //print("Fallo conexion TipoDocumentos ${response.statusCode.toString()}");
        return null;
      }
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<List<Banco?>?> getBancos() async {
    var url = Uri.parse(Util.URL_BASE + "/catalogos/getBancos");
    try {
      final response = await get(url);
      if (response.statusCode == 200) {
        //print(Util.utf8convert(response.body));
        var typeBancosObjsJson =
            jsonDecode(Util.utf8convert(response.body)) as List;
        List<Banco?> bancosObject =
            typeBancosObjsJson.map((json) => Banco.fromJson(json)).toList();
        return bancosObject;
      } else {
        //print("Fallo conexion Bancos ${response.statusCode.toString()}");
        return null;
      }
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<List<TipoTarjeta?>?> getTiposTarjeta() async {
    var url = Uri.parse(Util.URL_BASE + "/catalogos/getTipoTarjeta");
    try {
      final response = await get(url);
      if (response.statusCode == 200) {
        //print(Util.utf8convert(response.body));
        var tipoTarjetasObjsJson =
            jsonDecode(Util.utf8convert(response.body)) as List;
        List<TipoTarjeta?> tipoTarjetaObject = tipoTarjetasObjsJson
            .map((json) => TipoTarjeta.fromJson(json))
            .toList();
        return tipoTarjetaObject;
      } else {
        //print("Fallo conexion Bancos ${response.statusCode.toString()}");
        return null;
      }
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<List<Organizacion?>?> getOrganizaciones() async {
    var url = Uri.parse(Util.URL_BASE + "/catalogos/getOrganizaciones");
    try {
      final response = await get(url);
      if (response.statusCode == 200) {
        //print(Util.utf8convert(response.body));
        var organizacioonesObjsJson =
            jsonDecode(Util.utf8convert(response.body)) as List;
        List<Organizacion?> organizacionesObject = organizacioonesObjsJson
            .map((json) => Organizacion.fromJson(json))
            .toList();
        return organizacionesObject;
      } else {
        //print("Fallo conexion Organizaciones ${response.statusCode.toString()}");
        return null;
      }
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<List<Ocupacion?>?> getOcupaciones() async {
    var url = Uri.parse(Util.URL_BASE + "/catalogos/getOcupaciones");
    try {
      final response = await get(url);
      if (response.statusCode == 200) {
        //print(Util.utf8convert(response.body));
        var ocupacionesObjsJson =
            jsonDecode(Util.utf8convert(response.body)) as List;
        List<Ocupacion?> ocupacionesObject = ocupacionesObjsJson
            .map((json) => Ocupacion.fromJson(json))
            .toList();
        return ocupacionesObject;
      } else {
        //print("Fallo conexion Ocupaciones ${response.statusCode.toString()}");
        return null;
      }
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<List<EntidadFederativa?>?> getEntidades(String pais) async {
    var url = Uri.parse(Util.URL_BASE + "/catalogos/getEntidades/" + pais);
    try {
      final response = await get(url);
      if (response.statusCode == 200) {
        //print(Util.utf8convert(response.body));
        var entidadesObjsJson =
            jsonDecode(Util.utf8convert(response.body)) as List;
        List<EntidadFederativa?> entidadesObject = entidadesObjsJson
            .map((json) => EntidadFederativa.fromJson(json))
            .toList();
        return entidadesObject;
      } else {
        //print("Fallo conexion Entidades ${response.statusCode.toString()}");
        return null;
      }
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<List<Municipio?>?> getMunicipios(String estado) async {
    var url = Uri.parse(Util.URL_BASE + "/catalogos/getMunicipios/" + estado);
    try {
      final response = await get(url);
      if (response.statusCode == 200) {
        //print(Util.utf8convert(response.body));
        var municipiosObjsJson =
            jsonDecode(Util.utf8convert(response.body)) as List;
        List<Municipio?> municipiosObject =
            municipiosObjsJson.map((json) => Municipio.fromJson(json)).toList();
        return municipiosObject;
      } else {
        //print("Fallo conexion Municipios ${response.statusCode.toString()}");
        return null;
      }
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<List<Object>?> getSociosEntrega(String pais) async {
    return null;
  }
}
