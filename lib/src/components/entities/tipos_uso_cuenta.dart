class TiposUsoCuenta {
  late int idTipousocuenta;
  late String tipoUsocuenta;

  TiposUsoCuenta(this.idTipousocuenta, this.tipoUsocuenta);

  static TiposUsoCuenta? fromJson(dynamic json) {
    return json == null
        ? null
        : TiposUsoCuenta(
            json["idTipousocuenta"] as int, json["tipoUsocuenta"] as String);
  }

  Map toJson() {
    return {"idTipousocuenta": idTipousocuenta, "tipoUsocuenta": tipoUsocuenta};
  }

  @override
  String toString() {
    return 'TiposUsoCuenta{idTipousocuenta: $idTipousocuenta, tipoUsocuenta: $tipoUsocuenta}';
  }
}
