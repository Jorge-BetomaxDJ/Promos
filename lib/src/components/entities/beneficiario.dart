import 'package:promos/src/components/entities/beneficiario_register.dart';
import 'package:promos/src/components/entities/entidad_federativa.dart';
import 'package:promos/src/components/entities/municipio.dart';

import 'cuenta_bancaria.dart';
import 'documento.dart';

class Beneficiario {
  late int idBeneficiario;
  late String folioIne;
  late String nombre;
  late String apPaterno;
  late String apMaterno;
  late int telefono;
  late String email;
  late EntidadFederativa? entidad;
  late String fechaNacimiento;
  late String? genero;
  late int codigoPais;
  late String ciudad;
  late Municipio? municipio;
  late List<Documento>? documentos;
  late List<CuentaBancaria>? cuentasBancarias;
  late String idPangea;

  Beneficiario(
      this.idBeneficiario,
      this.folioIne,
      this.nombre,
      this.apPaterno,
      this.apMaterno,
      this.telefono,
      this.email,
      this.entidad,
      this.fechaNacimiento,
      this.genero,
      this.codigoPais,
      this.ciudad,
      this.municipio,
      this.documentos,
      this.cuentasBancarias,
      this.idPangea);

  Beneficiario.fromBeneficiarioRegister(
      BeneficiarioRegister beneficiarioRegister) {
    this.folioIne = beneficiarioRegister.folioIne;
    this.nombre = beneficiarioRegister.nombre;
    this.apPaterno = beneficiarioRegister.apPaterno;
    this.apMaterno = beneficiarioRegister.apMaterno;
    this.telefono = beneficiarioRegister.telefono;
    this.email = beneficiarioRegister.email;
    this.entidad = beneficiarioRegister.entidad;
    this.fechaNacimiento = beneficiarioRegister.fechaNacimiento;
    this.genero = beneficiarioRegister.genero;
    this.ciudad = beneficiarioRegister.ciudad;
  }

  static Beneficiario? fromJson(Map<String, dynamic>? json) {
    List<Documento>? _documentos;
    if (json != null) {
      if (json["documentos"] != null) {
        var documentosObjsJson = json["documentos"] as List;
        _documentos = documentosObjsJson
            .map((e) => Documento.formJson(e))
            .cast<Documento>()
            .toList();
      }
    }
    List<CuentaBancaria>? _cuentasBancarias;
    if (json != null) {
      if (json["cuentasBancarias"] != null) {
        var cuentasBancariasObjJson = json["cuentasBancarias"] as List;
        _cuentasBancarias = cuentasBancariasObjJson
            .map((e) => CuentaBancaria.fromJson(e))
            .cast<CuentaBancaria>()
            .toList();
      }
    }

    return json == null
        ? null
        : Beneficiario(
            json["idBeneficiario"] as int,
            json["folioIne"] as String,
            json["nombre"] as String,
            json["apPaterno"] as String,
            json["apMaterno"] as String,
            json["telefono"] as int,
            json["email"] as String,
            EntidadFederativa.fromJson(json["entidad"]),
            json["fechaNacimiento"] as String,
            json["genero"] as String,
            json["codigoPais"] as int,
            json["ciudad"] as String,
            Municipio.fromJson(json["municipioBean"]),
            _documentos,
            _cuentasBancarias,
            json["idPangea"] as String);
  }

  Map toJson() {
    Map? entidad = this.entidad != null ? this.entidad?.toJson() : null;
    Map? municipio = this.municipio != null ? this.municipio?.toJson() : null;
    List<Map>? documentos = this.documentos != null
        ? this.documentos?.map((e) => e.toJson()).toList()
        : null;
    List<Map>? cuentasBancarias = this.cuentasBancarias != null
        ? this.cuentasBancarias?.map((e) => e.toJson()).toList()
        : null;
    return {
      "idBeneficiario": idBeneficiario,
      "folioIne": folioIne,
      "nombre": nombre,
      "apPaterno": apPaterno,
      "apMaterno": apMaterno,
      "telefono": telefono,
      "email": email,
      "entidad": entidad,
      "fechaNacimiento": fechaNacimiento,
      "genero": genero,
      "codigoPais": codigoPais,
      "ciudad": ciudad,
      "municipioBean": municipio,
      // "statusBean": statusBean,
      "documentos": documentos,
      "cuentasBancarias": cuentasBancarias,
      "idPangea": idPangea
    };
  }

  @override
  String toString() {
    return 'Beneficiario{idBeneficiario: $idBeneficiario, folioIne: $folioIne, nombre: $nombre, apPaterno: $apPaterno, apMaterno: $apMaterno, telefono: $telefono, email: $email, entidad: $entidad, fechaNacimiento: $fechaNacimiento, genero: $genero, codigoPais: $codigoPais, ciudad: $ciudad, municipio: $municipio, documentos: $documentos, cuentasBancarias: $cuentasBancarias, idPangea: $idPangea}';
  }
}
