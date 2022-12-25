class Usuario {
  late String nombre;
  late String apPaterno;
  late String apMaterno;
  late bool bloquearUsuario;
  late bool buscarPorAgentCode;
  late bool cartaPorte;
  late bool comercioExterior;
  late String correoElectronico;
  late int estatus;
  late int idCliente;
  late int idEmisor;
  late int idRol;
  late int idSociedad;
  late int idUsuario;

  Usuario(
    this.nombre,
    this.apPaterno,
    this.apMaterno,
  );

  static Usuario? fromJson(dynamic json) {
    return json == null
        ? null
        : Usuario(json["nombre"] as String, json["apPaterno"] as String,
            json["apMaterno"] as String);
  }

  Map toJson() {
    return {
      "nombre": nombre,
      "apPaterno": apPaterno,
      "apMaterno": apMaterno,
    };
  }
}
