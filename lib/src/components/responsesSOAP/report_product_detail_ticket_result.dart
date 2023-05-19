// ignore_for_file: unnecessary_question_mark

class ReportProductDetailTicketResult {
  ReportProductDetailTicketResult({
    this.schema,
    this.diffgram,
  });

  Schema? schema;
  Diffgram? diffgram;

  factory ReportProductDetailTicketResult.fromJson(Map<String, dynamic> json) =>
      ReportProductDetailTicketResult(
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
    this.idRow,
    this.name,
    this.value,
    this.idStyle,
    this.fontBold,
    this.fontSize,
    this.displaOrder,
    this.isline,
    this.isTitle,
  });

  int? idRow;
  String? name;
  dynamic? value;
  int? idStyle;
  bool? fontBold;
  int? fontSize;
  int? displaOrder;
  bool? isline;
  bool? isTitle;

  factory TableL.fromJson(Map<String, dynamic> json) => TableL(
        idRow: json["IDRow"] != null ? int.parse(json["IDRow"]) : 0,
        name: json["Name"] ?? "",
        value: json["Value"] ?? "",
        idStyle: json["IDStyle"] != null ? int.parse(json["IDStyle"]) : 0,
        fontBold: json["Font_Bold"] == "true",
        fontSize: json["Font_size"] != null ? int.parse(json["Font_size"]) : 0,
        displaOrder:
            json["DisplaOrder"] != null ? int.parse(json["DisplaOrder"]) : 0,
        isline: json["Isline"] == "true",
        isTitle: json["IsTitle"] == "true",
      );

  Map<String, dynamic> toJson() => {
        "IDRow": idRow,
        "Name": name,
        "Value": value,
        "IDStyle": idStyle,
        "Font_Bold": fontBold,
        "Font_size": fontSize,
        "DisplaOrder": displaOrder,
        "Isline": isline,
        "IsTitle": isTitle,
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
