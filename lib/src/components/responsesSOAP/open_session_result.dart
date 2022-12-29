// To parse this JSON data, do
//
//     final openSessionResponse = openSessionResponseFromJson(jsonString);

//import 'dart:convert';

//List<OpenSessionResponse> openSessionResponseFromJson(String str) => List<OpenSessionResponse>.from(json.decode(str).map((x) => OpenSessionResponse.fromJson(x)));

//String openSessionResponseToJson(List<OpenSessionResponse> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class OpenSessionResponse {
  OpenSessionResponse({
    this.sessionId,
    this.folioSerie,
    this.folioStartNumber,
    this.cantTicketCreated,
    this.dateTimeOpen,
    this.dateTimeClose,
    this.isOpen,
    this.cashTheoreticalAmount,
    this.creditCardAmount,
    this.handPayAmount,
    this.success,
    this.errorCode,
    this.errorMessage,
  });

  late int? sessionId;
  late String? folioSerie;
  late int? folioStartNumber;
  late int? cantTicketCreated;
  late String? dateTimeOpen;
  late String? dateTimeClose;
  late bool? isOpen;
  late double? cashTheoreticalAmount;
  late double? creditCardAmount;
  late double? handPayAmount;
  late bool? success;
  late int? errorCode;
  late String? errorMessage;

  factory OpenSessionResponse.fromJson(Map<String, dynamic> json) => OpenSessionResponse(
    sessionId: int.parse(json["SessionID"]),
    folioSerie: json["FolioSerie"],
    folioStartNumber: int.parse(json["FolioStartNumber"]),
    cantTicketCreated: int.parse(json["CantTicketCreated"]),
    dateTimeOpen: json["DateTimeOpen"],
    dateTimeClose: json["DateTimeClose"],
    isOpen: json["IsOpen"].toLowerCase() == 'true',
    cashTheoreticalAmount: double.parse(json["CashTheoreticalAmount"].toDouble()),
    creditCardAmount: double.parse(json["CreditCardAmount"].toDouble()),
    handPayAmount: double.parse(json["HandPayAmount"].toDouble()),
    success: json["Success"].toLowerCase() == 'true',
    errorCode: int.parse(json["ErrorCode"]),
    errorMessage: json["ErrorMessage"],
  );

  Map<String, dynamic> toJson() => {
    "SessionID": sessionId,
    "FolioSerie": folioSerie,
    "FolioStartNumber": folioStartNumber,
    "CantTicketCreated": cantTicketCreated,
    "DateTimeOpen": dateTimeOpen,
    "DateTimeClose": dateTimeClose,
    "IsOpen": isOpen,
    "CashTheoreticalAmount": cashTheoreticalAmount,
    "CreditCardAmount": creditCardAmount,
    "HandPayAmount": handPayAmount,
    "Success": success,
    "ErrorCode": errorCode,
    "ErrorMessage": errorMessage,
  };

  @override
  String toString() {
    return 'OpenCashierSessionResult{		sessionId:	$sessionId,folioSerie:    $folioSerie,'
        'cantTicketCreated:    $cantTicketCreated,dateTimeOpen:    $dateTimeOpen,'
        'dateTimeClose:    $dateTimeClose,    isOpen:    $isOpen,'
        'cashTheoreticalAmount:    $cashTheoreticalAmount,    creditCardAmount:    $creditCardAmount,'
        'handPayAmount:    $handPayAmount,    success:    $success,    '
        'errorCode:    $errorCode}';
  }
}
