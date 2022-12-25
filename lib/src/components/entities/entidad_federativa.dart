class EntidadFederativa {
  int idEstado;
  String codigo;
  String nombre;

  EntidadFederativa(this.idEstado, this.codigo, this.nombre);

  static EntidadFederativa? fromJson(dynamic json) {
    return json == null
        ? null
        : EntidadFederativa(json["idEstado"] as int, json["codigo"] as String,
            json["nombre"] as String);
  }

  Map toJson() {
    return {"idEstado": idEstado, "codigo": codigo, "nombre": nombre};
  }

  @override
  String toString() {
    return 'EntidadFederativa{idEstado: $idEstado, codigo: $codigo, nombre: $nombre}';
  }
}
