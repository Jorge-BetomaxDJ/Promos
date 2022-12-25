class TipoTarjeta {
  late int idtipoTarjeta;
  late String nombre;

  TipoTarjeta(this.idtipoTarjeta, this.nombre);

  static TipoTarjeta? fromJson(json) {
    return json == null
        ? null
        : TipoTarjeta(json["idtipoTarjeta"] as int, json["nombre"] as String);
  }

  Map toJson() {
    return {
      "idtipoTarjeta": idtipoTarjeta,
      "nombre": nombre,
    };
  }

  @override
  String toString() {
    return 'TipoTarjeta{idtipoTarjeta: $idtipoTarjeta, nombre: $nombre}';
  }
}
