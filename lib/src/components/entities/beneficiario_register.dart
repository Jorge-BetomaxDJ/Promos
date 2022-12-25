import 'package:promos/src/components/entities/entidad_federativa.dart';
import 'package:promos/src/components/entities/municipio.dart';

class BeneficiarioRegister {
  late String nombre;
  late String apPaterno;
  late String apMaterno;
  late int telefono;
  late String folioIne;
  late String fechaNacimiento;
  late EntidadFederativa entidad;
  late String email;
  late String genero;
  late int codigoPais;
  late String ciudad;
  late Municipio municipio;

  Map toJson() {
    Map? entidad = this.entidad != null ? this.entidad.toJson() : null;
    Map? municipio = this.municipio != null ? this.municipio.toJson() : null;
    return {
      "telefono": telefono,
      "nombre": nombre,
      "apPaterno": apPaterno,
      "apMaterno": apMaterno,
      "folioIne": folioIne,
      "fechaNacimiento": fechaNacimiento,
      "entidad": entidad,
      "genero": genero,
      "email": email,
      "codigoPais": codigoPais,
      "ciudad": ciudad,
      "municipioBean": municipio
    };
  }

  @override
  String toString() {
    return 'BeneficiarioRegister{nombre: $nombre, apPaterno: $apPaterno, apMaterno: $apMaterno, telefono: $telefono, folioIne: $folioIne, fechaNacimiento: $fechaNacimiento, entidad: $entidad, email: $email, genero: $genero, codigoPais: $codigoPais, ciudad: $ciudad, municipio: $municipio}';
  }
}
