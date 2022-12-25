import 'package:promos/src/components/entities/beneficiario.dart';
import 'package:promos/src/components/entities/cuenta_bancaria.dart';
import 'package:promos/src/components/entities/status_bean.dart';
import 'package:promos/src/components/entities/promocion.dart';

class Envio {
  late int? idEnvio;
  late double? comision;
  late String? concepto;
  late String? fechaHora;
  late String? folio;
  late double? impuestos;
  late double? monto;
  late String? observaciones;
  late double? tipoCambio;
  late Beneficiario? beneficiario;
  late CuentaBancaria? cuentaEnvio;
  late CuentaBancaria? cuentaReceptor;
  late Promocion? promocion;
  late StatusBean? statusBean;

  //extras
  late double? montoRecibir;
  late double? COMISION;
  late double? COMISION_ENVIO;

  Envio(
      this.idEnvio,
      this.comision,
      this.concepto,
      this.fechaHora,
      this.folio,
      this.impuestos,
      this.monto,
      this.observaciones,
      this.tipoCambio,
      this.beneficiario,
      this.cuentaEnvio,
      this.cuentaReceptor,
      this.promocion,
      this.statusBean);

  static Envio? fromJson(dynamic json) {
    return json == null
        ? null
        : Envio(
            json["idEnvio"] as int,
            json["comision"] as double,
            json["concepto"] as String,
            json["fechaHora"] as String,
            json["folio"] as String,
            json["impuestos"] as double,
            json["monto"] as double,
            json["observaciones"] as String,
            json["tipoCambio"] as double,
            Beneficiario.fromJson(json["beneficiario"]),
            CuentaBancaria.fromJson(json["cuentaEnvio"]),
            CuentaBancaria.fromJson(json["cuentaReceptor"]),
            Promocion.fromJson(json["promocion"]),
            StatusBean.fromJson(json["statusBean"]));
  }

  Map toJson() {
    Map? beneficiario =
        this.beneficiario != null ? this.beneficiario?.toJson() : null;
    Map? cuentaEnvio =
        this.cuentaEnvio != null ? this.cuentaEnvio?.toJson() : null;
    Map? cuentaReceptor =
        this.cuentaReceptor != null ? this.cuentaReceptor?.toJson() : null;
    Map? promocion = this.promocion != null ? this.promocion?.toJson() : null;
    Map? statusBean =
        this.statusBean != null ? this.statusBean?.toJson() : null;
    return {
      "idEnvio": idEnvio,
      "comision": comision,
      "concepto": concepto,
      "fechaHora": fechaHora,
      "impuestos": impuestos,
      "monto": monto,
      "observaciones": observaciones,
      "tipoCambio": tipoCambio,
      "beneficiario": beneficiario,
      "cuentaEnvio": cuentaEnvio,
      "cuentaReceptor": cuentaReceptor,
      "promocion": promocion,
      "statusBean": statusBean
    };
  }

  @override
  String toString() {
    return 'Envio{idEnvio: $idEnvio, comision: $comision, concepto: $concepto, fechaHora: $fechaHora, folio: $folio, impuestos: $impuestos, monto: $monto, observaciones: $observaciones, tipoCambio: $tipoCambio, beneficiario: $beneficiario, cuentaEnvio: $cuentaEnvio, cuentaReceptor: $cuentaReceptor, promocion: $promocion, statusBean: $statusBean}';
  }
}
