import 'package:promos/src/components/entities/envio.dart';

class TransferenciaRequest {
  Envio? envio;

  TransferenciaRequest(this.envio);

  static TransferenciaRequest? fromJson(dynamic json) {
    return json == null
        ? null
        : TransferenciaRequest(Envio.fromJson(json["envio"]));
  }

  Map toJson() {
    Map? envio = this.envio != null ? this.envio?.toJson() : null;

    return {"envio": envio};
  }

  @override
  String toString() {
    return 'TransferenciaRequest{envio: $envio}';
  }
}
