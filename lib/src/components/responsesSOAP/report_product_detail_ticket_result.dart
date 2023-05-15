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

  factory Table.fromJson(Map<String, dynamic> json) => Table(
        idRow: json["IDRow"],
        name: json["Name"],
        value: json["Value"],
        idStyle: json["IDStyle"],
        fontBold: json["Font_Bold"],
        fontSize: json["Font_size"],
        displaOrder: json["DisplaOrder"],
        isline: json["Isline"],
        isTitle: json["IsTitle"],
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

  factory PurpleComplexType.fromJson(Map<String, dynamic> json) =>
      PurpleComplexType(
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

  factory FluffyComplexType.fromJson(Map<String, dynamic> json) =>
      FluffyComplexType(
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
