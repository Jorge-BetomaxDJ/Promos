// ignore_for_file: prefer_null_aware_operators, file_names

class GetLastTop10TicketCreatesResult {
  GetLastTop10TicketCreatesResult({
    this.schema,
    this.diffgram,
  });

  Schema? schema;
  Diffgram? diffgram;

  factory GetLastTop10TicketCreatesResult.fromJson(Map<String, dynamic> json) =>
      GetLastTop10TicketCreatesResult(
        schema: Schema.fromJson(json["xs:schema"]),
        diffgram: json["diffgr:diffgram"] != null
            ? Diffgram.fromJson(json["diffgr:diffgram"])
            : Diffgram(newDataSet: NewDataSet(table: [])),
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
        table: List<Table>.from(json["Table"] == null
            ? []
            : json["Table"] != null && json["Table"] is List
                ? json["Table"].map((x) => Table.fromJson(x))
                : [Table.fromJson(json["Table"])]),
      );

  Map<String, dynamic> toJson() => {
        "Table": List<dynamic>.from(table!.map((x) => x.toJson())),
      };
}

class Table {
  Table({
    this.ticketNumber,
    this.datetimeCreate,
    this.currentStatusName,
    this.amount,
    this.amountCurrentBalance,
    this.amountCashierPaid,
    this.area,
    this.dateTimeCashierPaid,
  });

  dynamic ticketNumber;
  DateTime? datetimeCreate;
  String? currentStatusName;
  double? amount;
  double? amountCurrentBalance;
  double? amountCashierPaid;
  int? area;
  DateTime? dateTimeCashierPaid;

  factory Table.fromJson(Map<String, dynamic> json) => Table(
        ticketNumber: json["TicketNumber"],
        datetimeCreate: DateTime.parse(json["DatetimeCreate"]),
        currentStatusName: json["CurrentStatusName"],
        amount: double.parse(json["Amount"]),
        amountCurrentBalance: double.parse(json["AmountCurrentBalance"]),
        amountCashierPaid: double.parse(json["AmountCashierPaid"]),
        area: int.parse(json["Area"]),
        dateTimeCashierPaid: json["DateTimeCashierPaid"] == null
            ? null
            : DateTime.parse(json["DateTimeCashierPaid"]),
      );

  Map<String, dynamic> toJson() => {
        "TicketNumber": ticketNumber,
        "DatetimeCreate": datetimeCreate?.toIso8601String(),
        "CurrentStatusName": currentStatusName,
        "Amount": amount,
        "AmountCurrentBalance": amountCurrentBalance,
        "AmountCashierPaid": amountCashierPaid,
        "Area": area,
        "DateTimeCashierPaid": dateTimeCashierPaid == null
            ? null
            : dateTimeCashierPaid?.toIso8601String(),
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
