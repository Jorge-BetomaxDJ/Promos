import 'package:promos/src/components/entities/niveles_uso.dart';

class TypeDocument {
  late String nombre;
  late String clave;
  late int idTipoDocumento;
  late NivelesUso? nivelesUso;

  TypeDocument(this.nombre, this.clave, this.idTipoDocumento, this.nivelesUso);

  static TypeDocument? fromJson(dynamic json) {
    return TypeDocument(
        json['nombre'] as String,
        json['clave'] as String,
        json['idTipoDocumento'] as int,
        NivelesUso.fromJson(json["nivelesUso"]));
  }

  Map toJson() {
    // ignore: unnecessary_null_comparison
    Map? nivelesUso =
        this.nivelesUso != null ? this.nivelesUso?.toJson() : null;

    return {
      "nombre": nombre,
      "clave": clave,
      "idTipoDocumento": idTipoDocumento,
      "nivelesUso": nivelesUso
    };
  }

  @override
  String toString() {
    return 'TypeDocument{nombre: $nombre, clave: $clave, idTipoDocumento: $idTipoDocumento, nivelesUso: $nivelesUso}';
  }
}
