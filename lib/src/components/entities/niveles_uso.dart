class NivelesUso {
  int idNivel;
  double montoMaximoMensual;
  String nivel;
  double montoMaximoDiario;
  double montoMaximoSemanal;
  double minimoEnviar;

  NivelesUso(this.idNivel, this.montoMaximoMensual, this.nivel,
      this.montoMaximoDiario, this.montoMaximoSemanal, this.minimoEnviar);

  static NivelesUso? fromJson(dynamic json) {
    return json == null
        ? null
        : NivelesUso(
            json["idNivel"] as int,
            json["montoMaximoMensual"] as double,
            json["nivel"] as String,
            json["montoMaximoDiario"] as double,
            json["montoMaximoSemanal"] as double,
            json["minimoEnviar"] as double,
          );
  }

  Map toJson() => {
        "idNivel": idNivel,
        "montoMaximoMensual": montoMaximoMensual,
        "nivel": nivel,
        "montoMaximoDiario": montoMaximoDiario,
        "montoMaximoSemanal": montoMaximoSemanal,
        "minimoEnviar": minimoEnviar,
      };

  @override
  String toString() {
    return 'NivelesUso{idNivel: $idNivel, montoMaximoMensual: $montoMaximoMensual, nivel: $nivel, montoMaximoDiario: $montoMaximoDiario, montoMaximoSemanal: $montoMaximoSemanal, minimoEnviar: $minimoEnviar}';
  }
}
