class Promocion {
  int idPromociones;
  String descripcion;
  String promocion;

  Promocion(this.idPromociones, this.descripcion, this.promocion);

  static Promocion? fromJson(dynamic json) {
    return json == null
        ? null
        : Promocion(json["idPromociones"] as int, json["descripcion"] as String,
            json["promocion"] as String);
  }

  Map toJson() {
    return {
      "idPromociones": idPromociones,
      "descripcion": descripcion,
      "promocion": promocion
    };
  }

  @override
  String toString() {
    return 'Promociones{idPromociones: $idPromociones, descripcion: $descripcion, promocion: $promocion}';
  }
}
