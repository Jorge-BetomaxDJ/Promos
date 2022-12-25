class TipoCuentaBancaria {
  int idTipocuentabancaria;
  String tipoCuenta;

  TipoCuentaBancaria(this.idTipocuentabancaria, this.tipoCuenta);

  static TipoCuentaBancaria? fromJson(dynamic json) {
    return json == null
        ? null
        : TipoCuentaBancaria(
            json["idTipocuentabancaria"] as int, json["tipoCuenta"] as String);
  }

  Map toJson() {
    return {
      "idTipocuentabancaria": idTipocuentabancaria,
      "tipoCuenta": tipoCuenta,
    };
  }

  @override
  String toString() {
    return 'TipoCuentaBancaria{idTipocuentabancaria: $idTipocuentabancaria, tipoCuenta: $tipoCuenta}';
  }
}
