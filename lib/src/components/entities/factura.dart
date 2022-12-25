class Factura {
  String agentCode;
  String awb;
  int estatusPago;
  String fechaHoraFact;
  String fechaRegistro;
  String flightNumber;
  String folio;
  int idEmisor;
  int idEstatus;
  int idFactura;
  int idTipoDocto;
  int paginaFinal;
  int paginaInicial;
  bool reportadoSap;
  String rfcEmisor;
  String rfcReceptor;
  String serie;
  String shipper;
  double total;
  bool transporteAereo;
  bool transporteTerrestre;
  int version;
  String xml;

  Factura(
      this.agentCode,
      this.awb,
      this.estatusPago,
      this.fechaHoraFact,
      this.fechaRegistro,
      this.flightNumber,
      this.folio,
      this.idEmisor,
      this.idEstatus,
      this.idFactura,
      this.idTipoDocto,
      this.paginaFinal,
      this.paginaInicial,
      this.reportadoSap,
      this.rfcEmisor,
      this.rfcReceptor,
      this.serie,
      this.shipper,
      this.total,
      this.transporteAereo,
      this.transporteTerrestre,
      this.version,
      this.xml);

  static Factura? formJson(dynamic json) {
    return json == null
        ? null
        : Factura(
            json["agentCode"] as String,
            json["awb"] as String,
            json["estatusPago"] as int,
            json["fechaHoraFact"] as String,
            json["fechaRegistro"] as String,
            json["flightNumber"] as String,
            json["folio"] as String,
            json["idEmisor"] as int,
            json["idEstatus"] as int,
            json["idFactura"] as int,
            json["idTipoDocto"] as int,
            json["paginaFinal"] as int,
            json["paginaInicial"] as int,
            json["reportadoSap"] as bool,
            json["rfcEmisor"] as String,
            json["rfcReceptor"] as String,
            json["serie"] as String,
            json["shipper"] as String,
            json["total"] as double,
            json["transporteAereo"] as bool,
            json["transporteTerrestre"] as bool,
            json["version"] as int,
            json["xml"] as String,
          );
  }

  @override
  String toString() {
    return 'Factura{agentCode: $agentCode, awb: $awb, estatusPago: $estatusPago, fechaHoraFact: $fechaHoraFact, fechaRegistro: $fechaRegistro, flightNumber: $flightNumber, folio: $folio, idEmisor: $idEmisor, idEstatus: $idEstatus, idFactura: $idFactura, idTipoDocto: $idTipoDocto, paginaFinal: $paginaFinal, paginaInicial: $paginaInicial, reportadoSap: $reportadoSap, rfcEmisor: $rfcEmisor, rfcReceptor: $rfcReceptor, serie: $serie, shipper: $shipper, total: $total, transporteAereo: $transporteAereo, transporteTerrestre: $transporteTerrestre, version: $version, xml: $xml}';
  }
}
