class Municipio {
  int id;
  String clave;
  String nombre;

  Municipio(this.id, this.clave, this.nombre);

  static Municipio? fromJson(dynamic json) {
    return json == null
        ? null
        : Municipio(json["id"] as int, json["clave"] as String,
            json["nombre"] as String);
  }

  Map toJson() {
    return {"id": id, "clave": clave, "nombre": nombre};
  }

  @override
  String toString() {
    return 'Municipio{id: $id, clave: $clave, nombre: $nombre}';
  }
}
