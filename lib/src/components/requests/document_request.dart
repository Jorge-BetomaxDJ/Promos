class DocumentRequest {
  String name;
  String data;
  String tipo;
  String? numeroIdentificacion;

  DocumentRequest(this.name, this.data, this.tipo, this.numeroIdentificacion);

  Map toJson() => {
        "name": name,
        "data": data,
        "tipo": tipo,
        "numeroIdentificacion": numeroIdentificacion
      };
}
