class Ocupacion {
  int idOcupacion;
  String ocupacion;

  Ocupacion(this.idOcupacion, this.ocupacion);

  static Ocupacion? fromJson(dynamic json) {
    return json == null
        ? null
        : Ocupacion(json["idOcupacion"] as int, json["ocupacion"] as String);
  }

  Map toJson() {
    return {"idOcupacion": idOcupacion, "ocupacion": ocupacion};
  }

  @override
  String toString() {
    return 'Ocupacion{idOcupacion: $idOcupacion, ocupacion: $ocupacion}';
  }
}
