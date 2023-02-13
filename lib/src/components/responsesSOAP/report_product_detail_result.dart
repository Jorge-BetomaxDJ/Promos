class ReportProductDetailResult {
  ReportProductDetailResult({
    this.schema,
    this.diffgram,
  });

  Schema? schema;
  Diffgram? diffgram;

  factory ReportProductDetailResult.fromJson(Map<String, dynamic> json) => ReportProductDetailResult(
    schema: Schema.fromJson(json["schema"]),
    diffgram: Diffgram.fromJson(json["diffgram"]),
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

  List<Table>? table;

  factory NewDataSet.fromJson(Map<String, dynamic> json) => NewDataSet(
    table: List<Table>.from(json["Table"].map((x) => Table.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "Table": List<dynamic>.from(table!.map((x) => x.toJson())),
  };
}

class Table {
  Table({
    this.description,
    this.tktInTdv,
    this.tktOutTdv,
    this.netWinTdv,
    this.winTdv,
  });

  String? description;
  int? tktInTdv;
  int? tktOutTdv;
  int? netWinTdv;
  int? winTdv;

  factory Table.fromJson(Map<String, dynamic> json) => Table(
    description: json["Description"],
    tktInTdv: json["TktIn_TDV"],
    tktOutTdv: json["TktOut_TDV"],
    netWinTdv: json["NET_WIN_TDV"],
    winTdv: json["WIN_TDV"],
  );

  Map<String, dynamic> toJson() => {
    "Description": description,
    "TktIn_TDV": tktInTdv,
    "TktOut_TDV": tktOutTdv,
    "NET_WIN_TDV": netWinTdv,
    "WIN_TDV": winTdv,
  };
}

class Schema {
  Schema({
    this.element,
  });

  SchemaElement? element;

  factory Schema.fromJson(Map<String, dynamic> json) => Schema(
    element: SchemaElement.fromJson(json["element"]),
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
    complexType: PurpleComplexType.fromJson(json["complexType"]),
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

  factory PurpleComplexType.fromJson(Map<String, dynamic> json) => PurpleComplexType(
    choice: Choice.fromJson(json["choice"]),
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
    element: ChoiceElement.fromJson(json["element"]),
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
    complexType: FluffyComplexType.fromJson(json["complexType"]),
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

  factory FluffyComplexType.fromJson(Map<String, dynamic> json) => FluffyComplexType(
    sequence: Sequence.fromJson(json["sequence"]),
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
    element: List<String>.from(json["element"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "element": List<dynamic>.from(element!.map((x) => x)),
  };
}
