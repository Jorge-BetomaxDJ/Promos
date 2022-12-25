import 'package:promos/src/components/entities/factura.dart';

class FacturasResponse {
  bool error;
  int registros;
  List<Factura> respuesta;

  FacturasResponse(this.error, this.registros, this.respuesta);

  factory FacturasResponse.fromJson(dynamic json) {
    List<Factura>? _respuesta;

    if (json != null) {
      if (json["respuesta"] != null) {
        var documentosObjsJson = json["respuesta"] as List;
        _respuesta = documentosObjsJson
            .map((e) => Factura.formJson(e))
            .cast<Factura>()
            .toList();
      }
    }

    return FacturasResponse(
        json["error"] as bool, json["registros"] as int, _respuesta!);
  }
}
