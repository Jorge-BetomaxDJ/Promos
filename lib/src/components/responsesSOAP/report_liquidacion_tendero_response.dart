// ignore_for_file: unnecessary_question_mark, prefer_null_aware_operators

class ReportLiquidacionTenderoResult {
  ReportLiquidacionTenderoResult({
    this.schema,
    this.diffgram,
  });

  Schema? schema;
  Diffgram? diffgram;

  factory ReportLiquidacionTenderoResult.fromJson(Map<String, dynamic> json) =>
      ReportLiquidacionTenderoResult(
        schema: Schema.fromJson(json["xs:schema"]),
        diffgram: Diffgram.fromJson(json["diffgr:diffgram"]),
      );

  Map<String, dynamic> toJson() => {
        "schema": schema?.toJson(),
        "diffgram": diffgram?.toJson(),
      };
}

class Diffgram {
  Diffgram({
    this.newDataSet,
  });

  NewDataSet? newDataSet;

  factory Diffgram.fromJson(Map<String, dynamic> json) => Diffgram(
        newDataSet: NewDataSet.fromJson(json["NewDataSet"]),
      );

  Map<String, dynamic> toJson() => {
        "NewDataSet": newDataSet?.toJson(),
      };
}

class NewDataSet {
  NewDataSet({
    this.table,
  });

  List<TableL>? table;

  factory NewDataSet.fromJson(Map<String, dynamic> json) => NewDataSet(
        table: List<TableL>.from(json["Table"].map((x) => TableL.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "Table": List<dynamic>.from(table!.map((x) => x.toJson())),
      };
}

class TableL {
  TableL({
    this.gmSerialNumber,
    this.incTi,
    this.incTo,
    this.winMeter,
    this.progWap,
    this.colJuegosPart,
    this.iva,
    this.connection,
    this.totalUtilidadOperativa,
    this.totalEstablishmentPart,
    this.percentageEstablishment,
    this.tktInTdv,
    this.tktOutTdv,
    this.tktFlotante,
    this.winTktTdv,
    this.establishmentPartAccrued,
    this.collectionOrConsignment,
    this.establishment,
  });

  dynamic gmSerialNumber;
  String? incTi;
  String? incTo;
  String? winMeter;
  double? progWap;
  double? colJuegosPart;
  String? iva;
  double? connection;
  double? totalUtilidadOperativa;
  double? totalEstablishmentPart;
  double? percentageEstablishment;
  String? tktInTdv;
  String? tktOutTdv;
  String? tktFlotante;
  String? winTktTdv;
  String? establishmentPartAccrued;
  String? collectionOrConsignment;
  String? establishment;

  factory TableL.fromJson(Map<String, dynamic> json) => TableL(
        gmSerialNumber: json["GMSerialNumber"] ?? 0,
        incTi: json["IncTI"] ?? "",
        incTo: json["IncTO"] ?? "",
        winMeter: json["WinMeter"] ?? "",
        progWap: json["ProgWAP"] == null ? null : double.parse(json["ProgWAP"]),
        colJuegosPart: json["ColJuegosPart"] == null
            ? null
            : double.parse(json["ColJuegosPart"]),
        iva: json["IVA"] ?? "",
        connection: json["Connection"] == null
            ? null
            : double.parse(json["Connection"]),
        totalUtilidadOperativa: json["TotalUtilidadOperativa"] == null
            ? null
            : double.parse(json["TotalUtilidadOperativa"]),
        totalEstablishmentPart: json["TotalEstablishmentPart"] == null
            ? null
            : double.parse(json["TotalEstablishmentPart"]),
        percentageEstablishment: json["PercentageEstablishment"] == null
            ? 0
            : double.parse(json["PercentageEstablishment"]),
        tktInTdv: json["TktInTdv"] ?? "",
        tktOutTdv: json["TktOutTdv"] ?? "",
        tktFlotante: json["TktFlotante"] ?? "",
        winTktTdv: json["WinTktTdv"] ?? "",
        establishmentPartAccrued: json["EstablishmentPartAccrued"] ?? "",
        collectionOrConsignment: json["CollectionOrConsignment"] ?? "",
        establishment: json["Establishment"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "GMSerialNumber": gmSerialNumber,
        "IncTI": incTi,
        "IncTO": incTo,
        "WinMeter": winMeter,
        "ProgWAP": progWap,
        "ColJuegosPart": colJuegosPart,
        "IVA": iva,
        "Connection": connection,
        "TotalUtilidadOperativa": totalUtilidadOperativa,
        "TotalEstablishmentPart": totalEstablishmentPart,
        "PercentageEstablishment": percentageEstablishment,
        "TktInTdv": tktInTdv,
        "TktOutTdv": tktOutTdv,
        "TktFlotante": tktFlotante,
        "WinTktTdv": winTktTdv,
        "EstablishmentPartAccrued": establishmentPartAccrued,
        "CollectionOrConsignment": collectionOrConsignment,
        "Establishment": establishment,
      };
}

class Schema {
  Schema({
    this.element,
  });

  SchemaElement? element;

  factory Schema.fromJson(Map<String, dynamic> json) => Schema(
        element: SchemaElement.fromJson(json["xs:element"]),
      );

  Map<String, dynamic> toJson() => {
        "element": element?.toJson(),
      };
}

class SchemaElement {
  SchemaElement({
    this.complexType,
  });

  PurpleComplexType? complexType;

  factory SchemaElement.fromJson(Map<String, dynamic> json) => SchemaElement(
        complexType: PurpleComplexType.fromJson(json["xs:complexType"]),
      );

  Map<String, dynamic> toJson() => {
        "complexType": complexType?.toJson(),
      };
}

class PurpleComplexType {
  PurpleComplexType({
    this.choice,
  });

  Choice? choice;

  factory PurpleComplexType.fromJson(Map<String, dynamic> json) =>
      PurpleComplexType(
        choice: Choice.fromJson(json["xs:choice"]),
      );

  Map<String, dynamic> toJson() => {
        "choice": choice?.toJson(),
      };
}

class Choice {
  Choice({
    this.element,
  });

  ChoiceElement? element;

  factory Choice.fromJson(Map<String, dynamic> json) => Choice(
        element: ChoiceElement.fromJson(json["xs:element"]),
      );

  Map<String, dynamic> toJson() => {
        "element": element?.toJson(),
      };
}

class ChoiceElement {
  ChoiceElement({
    this.complexType,
  });

  FluffyComplexType? complexType;

  factory ChoiceElement.fromJson(Map<String, dynamic> json) => ChoiceElement(
        complexType: FluffyComplexType.fromJson(json["xs:complexType"]),
      );

  Map<String, dynamic> toJson() => {
        "complexType": complexType?.toJson(),
      };
}

class FluffyComplexType {
  FluffyComplexType({
    this.sequence,
  });

  Sequence? sequence;

  factory FluffyComplexType.fromJson(Map<String, dynamic> json) =>
      FluffyComplexType(
        sequence: Sequence.fromJson(json["xs:sequence"]),
      );

  Map<String, dynamic> toJson() => {
        "sequence": sequence?.toJson(),
      };
}

class Sequence {
  Sequence({
    this.element,
  });

  List<String>? element;

  factory Sequence.fromJson(Map<String, dynamic> json) => Sequence(
        element: json['xs:element'] == null
            ? null
            : List<String>.from(json["xs:element"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "element": List<dynamic>.from(element!.map((x) => x)),
      };
}
