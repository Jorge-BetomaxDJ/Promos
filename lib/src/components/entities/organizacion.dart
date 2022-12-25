class Organizacion {
  int idOrganizacion;
  String logo;
  String nombre;
  String clave;

  Organizacion(this.idOrganizacion, this.logo, this.nombre, this.clave);

  static Organizacion? fromJson(dynamic json) {
    return json == null
        ? null
        : Organizacion(json["idOrganizacion"] as int, json["logo"] as String,
            json["nombre"] as String, json["clave"] as String);
  }

  Map toJson() {
    return {
      "idOrganizacion": idOrganizacion,
      "logo": logo,
      "nombre": nombre,
      "clave": clave
    };
  }

  @override
  String toString() {
    return 'Organizacion{idOrganizacion: $idOrganizacion, logo: $logo, nombre: $nombre, clave: $clave}';
  }
}
