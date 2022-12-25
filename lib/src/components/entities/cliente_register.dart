import 'package:promos/src/components/entities/entidad_federativa.dart';
import 'package:promos/src/components/entities/ocupacion.dart';
import 'package:promos/src/components/entities/organizacion.dart';

class ClienteRegister {
  late String nombre;
  late String apPaterno;
  late String apMaterno;
  late int telefono;
  late String password;
  late String genero;
  // ignore: non_constant_identifier_names
  var fecha_nacimiento;
  late EntidadFederativa entidad;
  late Ocupacion ocupacion;
  late String email;
  late Organizacion organizaciones;
  late int codigoPais;
  late String direccion;
  late String ciudad;
  late String codigoPostal;

  Map toJson() {
    Map? organizaciones =
        this.organizaciones != null ? this.organizaciones.toJson() : null;
    Map? ocupacion = this.ocupacion != null ? this.ocupacion.toJson() : null;
    Map? entidad = this.entidad != null ? this.entidad.toJson() : null;
    return {
      "telefono": telefono,
      "nombre": nombre,
      "apPaterno": apPaterno,
      "apMaterno": apMaterno,
      "genero": genero,
      "fechaNacimiento": fecha_nacimiento,
      "entidad": entidad,
      "ocupacion": ocupacion,
      "password": password,
      "email": email,
      "organizaciones": organizaciones,
      "codigoPais": codigoPais,
      "direccion": direccion,
      "ciudad": ciudad,
      "codigoPostal": codigoPostal
    };
  }

  @override
  String toString() {
    return 'ClienteRegister{nombre: $nombre, apPaterno: $apPaterno, apMaterno: $apMaterno, telefono: $telefono, password: $password, genero: $genero, fecha_nacimiento: $fecha_nacimiento, entidad: $entidad, ocupacion: $ocupacion, email: $email, organizaciones: $organizaciones, codigoPais: $codigoPais, direccion: $direccion, ciudad: $ciudad, codigoPostal: $codigoPostal}';
  }
}
