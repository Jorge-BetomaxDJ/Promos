import 'package:promos/src/components/entities/status_bean.dart';
import 'package:promos/src/components/entities/tipo_cuenta_bancaria.dart';
import 'package:promos/src/components/entities/tipo_tarjeta.dart';
import 'package:promos/src/components/entities/tipos_uso_cuenta.dart';

import 'banco.dart';

class CuentaBancaria {
  int idCuentabancaria;
  String cuenta;
  String sucursal;
  int vencimientoMes;
  int vencimientoAnio;
  String alias;
  String titular;
  Banco? bancoBean;
  StatusBean? statusBean;
  TiposUsoCuenta? tiposUsoCuenta;
  TipoTarjeta? tipoTarjetaBean;
  TipoCuentaBancaria? tiposCuentabancaria;
  String idPangea;

  CuentaBancaria(
      this.idCuentabancaria,
      this.cuenta,
      this.sucursal,
      this.vencimientoMes,
      this.vencimientoAnio,
      this.alias,
      this.titular,
      this.bancoBean,
      this.statusBean,
      this.tiposUsoCuenta,
      this.tipoTarjetaBean,
      this.tiposCuentabancaria,
      this.idPangea);

  static CuentaBancaria? fromJson(dynamic json) {
    return json == null
        ? null
        : CuentaBancaria(
            json["idCuentabancaria"] as int,
            json["cuenta"] as String,
            json["sucursal"] as String,
            json["vencimientoMes"] as int,
            json["vencimientoAnio"] as int,
            json["alias"] as String,
            json["titular"] as String,
            Banco.fromJson(json["bancoBean"]),
            StatusBean.fromJson(json["statusBean"]),
            TiposUsoCuenta.fromJson(json["tiposUsoCuenta"]),
            TipoTarjeta.fromJson(json["tipoTarjetaBean"]),
            TipoCuentaBancaria.fromJson(json["tiposCuentabancaria"]),
            json["idPangea"] as String);
  }

  Map toJson() {
    Map? bancoBean = this.bancoBean != null ? this.bancoBean?.toJson() : null;
    Map? tipoTarjetaBean =
        this.tipoTarjetaBean != null ? this.tipoTarjetaBean?.toJson() : null;
    Map? statusBean =
        this.statusBean != null ? this.statusBean?.toJson() : null;
    Map? tiposUsoCuenta =
        this.tiposUsoCuenta != null ? this.tiposUsoCuenta?.toJson() : null;
    Map? tiposCuentabancaria = this.tiposCuentabancaria != null
        ? this.tiposCuentabancaria?.toJson()
        : null;

    return {
      "idCuentabancaria": idCuentabancaria,
      "cuenta": cuenta,
      "sucursal": sucursal,
      "vencimientoMes": vencimientoMes,
      "vencimientoAnio": vencimientoAnio,
      "alias": alias,
      "titular": titular,
      "bancoBean": bancoBean,
      "statusBean": statusBean,
      "tiposUsoCuenta": tiposUsoCuenta,
      "tipoTarjetaBean": tipoTarjetaBean,
      "tiposCuentabancaria": tiposCuentabancaria,
      "idPangea": idPangea
    };
  }

  @override
  String toString() {
    return 'CuentaBancaria{idCuentabancaria: $idCuentabancaria, cuenta: $cuenta, sucursal: $sucursal, vencimientoMes: $vencimientoMes, vencimientoAnio: $vencimientoAnio, alias: $alias, titular: $titular, bancoBean: $bancoBean, statusBean: $statusBean, tiposUsoCuenta: $tiposUsoCuenta, tipoTarjetaBean: $tipoTarjetaBean, tiposCuentabancaria: $tiposCuentabancaria, idPangea: $idPangea}';
  }
}
