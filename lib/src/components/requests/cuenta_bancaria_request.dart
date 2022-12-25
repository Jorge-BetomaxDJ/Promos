import 'package:promos/src/components/entities/beneficiario.dart';

class CuentaBancariaRequest {
  String? cuenta;
  String? sucursal;
  int? vencimientoMes;
  int? vencimientoAnio;
  String? titular;
  Beneficiario? beneficiario;
  String? alias;
  int? codigoPostal;
  String? token;

  CuentaBancariaRequest(
      this.cuenta,
      this.sucursal,
      this.vencimientoMes,
      this.vencimientoAnio,
      this.titular,
      this.beneficiario,
      this.alias,
      this.codigoPostal,
      this.token);

  static CuentaBancariaRequest? fromJson(dynamic json) {
    return json == null
        ? null
        : CuentaBancariaRequest(
            json["cuenta"] as String,
            json["sucursal"] as String,
            json["vencimientoMes"] as int,
            json["vencimientoAnio"] as int,
            json["titular"] as String,
            Beneficiario.fromJson(json["beneficiario"]),
            json["alias"] as String,
            json["codigoPostal"] as int,
            json["token"] as String);
  }

  Map toJson() {
    Map? beneficiario =
        this.beneficiario != null ? this.beneficiario?.toJson() : null;

    return {
      "cuenta": cuenta,
      "sucursal": sucursal,
      "vencimientoMes": vencimientoMes,
      "vencimientoAnio": vencimientoAnio,
      "titular": titular,
      "beneficiario": beneficiario,
      "alias": alias,
      "codigoPostal": codigoPostal,
      "token": token
    };
  }

  @override
  String toString() {
    return 'CuentaBancariaRequest{cuenta: $cuenta, sucursal: $sucursal, vencimientoMes: $vencimientoMes, vencimientoAnio: $vencimientoAnio, titular: $titular, beneficiario: $beneficiario, alias: $alias, codigoPostal: $codigoPostal, token: $token}';
  }
}
