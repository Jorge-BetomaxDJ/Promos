import 'package:promos/src/components/entities/beneficiario.dart';
import 'package:promos/src/components/entities/cuenta_bancaria.dart';
import 'package:promos/src/components/entities/documento.dart';
import 'package:promos/src/components/entities/entidad_federativa.dart';
import 'package:promos/src/components/entities/niveles_uso.dart';
import 'package:promos/src/components/entities/ocupacion.dart';
import 'package:promos/src/components/entities/organizacion.dart';
import 'package:promos/src/components/entities/status_bean.dart';

class Cliente {
  int idClientes;
  String nombre;
  String apPaterno;
  String apMaterno;
  int telefono;
  String genero;
  // ignore: non_constant_identifier_names
  var fecha_nacimiento;
  EntidadFederativa? entidad;
  Ocupacion? ocupacion;
  String email;
  int codigoPais;
  String direccion;
  String ciudad;
  String codigoPostal;

  NivelesUso? nivelesUso;
  StatusBean? statusBean;
  List<Documento>? documentos;
  List<Beneficiario>? beneficiarios;
  Organizacion? organizaciones;
  List<CuentaBancaria> cuentasBancarias;
  String idPangea;

//por agregar clases
  var envios;

  Cliente(
      this.idClientes,
      this.nombre,
      this.apPaterno,
      this.apMaterno,
      this.telefono,
      this.genero,
      this.fecha_nacimiento,
      this.entidad,
      this.ocupacion,
      this.email,
      this.codigoPais,
      this.direccion,
      this.ciudad,
      this.codigoPostal,
      this.nivelesUso,
      this.statusBean,
      this.documentos,
      this.beneficiarios,
      this.organizaciones,
      this.cuentasBancarias,
      this.envios,
      this.idPangea);

  static Cliente? fromJson(dynamic json) {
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

    List<Beneficiario>? _beneficiarios;
    if (json != null) {
      if (json["beneficiarios"] != null) {
        var beneficiariosObjsJson = json["beneficiarios"] as List;
        _beneficiarios = beneficiariosObjsJson
            .map((e) => Beneficiario.fromJson(e))
            .cast<Beneficiario>()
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
        : Cliente(
            json["idClientes"] as int,
            json["nombre"] as String,
            json["apPaterno"] as String,
            json["apMaterno"] as String,
            json["telefono"] as int,
            json["genero"] as String,
            json["fecha_nacimiento"] as String,
            EntidadFederativa.fromJson(json["entidad"]),
            Ocupacion.fromJson(json["ocupacion"]),
            json["email"] as String,
            json["codigoPais"] as int,
            json["direccion"] as String,
            json["ciudad"] as String,
            json["codigoPostal"] as String,
            NivelesUso.fromJson(json["nivelesUso"]),
            StatusBean.fromJson(json["statusBean"]),
            _documentos,
            _beneficiarios!,
            Organizacion.fromJson(json["organizaciones"]),
            _cuentasBancarias!,
            json["envios"],
            json["idPangea"] as String);
  }

  Map toJson() {
    // ignore: unnecessary_null_comparison
    Map? nivelesUso =
        this.nivelesUso != null ? this.nivelesUso?.toJson() : null;
    // ignore: unnecessary_null_comparison
    var statusBean = this.statusBean != null ? this.statusBean?.toJson() : null;
    // ignore: unnecessary_null_comparison
    Map? entidad = this.entidad != null ? this.entidad?.toJson() : null;
    // ignore: unnecessary_null_comparison
    Map? ocupacion = this.ocupacion != null ? this.ocupacion?.toJson() : null;
    Map? organizaciones =
        // ignore: unnecessary_null_comparison
        this.organizaciones != null ? this.organizaciones?.toJson() : null;
    // ignore: unnecessary_null_comparison
    List<Map>? documentos = this.documentos != null
        ? this.documentos?.map((e) => e.toJson()).toList()
        : null;
    // ignore: unnecessary_null_comparison
    List<Map>? beneficiarios = this.beneficiarios != null
        ? this.beneficiarios?.map((e) => e.toJson()).toList()
        : null;
    // ignore: unnecessary_null_comparison
    List<Map>? cuentasBancarias = this.cuentasBancarias != null
        ? this.cuentasBancarias.map((e) => e.toJson()).toList()
        : null;
    return {
      "idClientes": idClientes,
      "nombre": nombre,
      "apPaterno": apPaterno,
      "apMaterno": apMaterno,
      "telefono": telefono,
      "genero": genero,
      "fecha_nacimiento": fecha_nacimiento,
      "entidad": entidad,
      "ocupacion": ocupacion,
      "email": email,
      "codigoPais": codigoPais,
      "direccion": direccion,
      "ciudad": ciudad,
      "codigoPostal": codigoPostal,
      "nivelesUso": nivelesUso,
      "statusBean": statusBean,
      "documentos": documentos,
      "beneficiarios": beneficiarios,
      "organizaciones": organizaciones,
      "cuentasBancarias": cuentasBancarias,
      "envios": envios,
      "idPangea": idPangea
    };
  }

  @override
  String toString() {
    return 'Cliente{idClientes: $idClientes, nombre: $nombre, apPaterno: $apPaterno, apMaterno: $apMaterno, telefono: $telefono, genero: $genero, fecha_nacimiento: $fecha_nacimiento, entidad: $entidad, ocupacion: $ocupacion, email: $email, codigoPais: $codigoPais, direccion: $direccion, ciudad: $ciudad, codigoPostal: $codigoPostal, nivelesUso: $nivelesUso, statusBean: $statusBean, documentos: $documentos, beneficiarios: $beneficiarios, organizaciones: $organizaciones, cuentasBancarias: $cuentasBancarias, idPangea: $idPangea, envios: $envios}';
  }
}
