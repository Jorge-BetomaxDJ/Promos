class StatusBean {
  int idStatus;
  String nombre;

  StatusBean(this.idStatus, this.nombre);

  static StatusBean? fromJson(dynamic json) {
    return json == null
        ? null
        : StatusBean(json["idStatus"] as int, json["nombre"] as String);
  }

  Map toJson() => {"idStatus": idStatus, "nombre": nombre};

  @override
  String toString() {
    return 'StatusBean{idStatus: $idStatus, nombre: $nombre}';
  }
}
