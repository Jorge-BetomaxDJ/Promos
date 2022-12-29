// To parse this JSON data, do
//
//     final getSessionInfoResult = getSessionInfoResultFromJson(jsonString);

//import 'dart:convert';

//List<GetSessionInfoResult> getSessionInfoResultFromJson(String str) => List<GetSessionInfoResult>.from(json.decode(str).map((x) => GetSessionInfoResult.fromJson(x)));

//String getSessionInfoResultToJson(List<GetSessionInfoResult> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class GetSessionInfoResult {
  GetSessionInfoResult({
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

  factory GetSessionInfoResult.fromJson(Map<String, dynamic> json) => GetSessionInfoResult(
    sessionId: int.parse(json["SessionID"]),
    folioSerie: json["FolioSerie"],
    folioStartNumber: int.parse(json["FolioStartNumber"]),
    cantTicketCreated: int.parse(json["CantTicketCreated"]),
    dateTimeOpen: json["DateTimeOpen"],
    dateTimeClose: json["DateTimeClose"],
    isOpen: json["IsOpen"].toLowerCase() == 'true',
    cashTheoreticalAmount:double.tryParse(json["CashTheoreticalAmount"].toDouble())?? 0.0,
    creditCardAmount: double.tryParse(json["CreditCardAmount"].toDouble()) ?? 0.0,
    handPayAmount: double.tryParse(json["HandPayAmount"].toDouble()) ?? 0.0,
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
    return 'GetCashierSessionInfoResult{		sessionId:	$sessionId,folioSerie:    $folioSerie,'
        'cantTicketCreated:    $cantTicketCreated,dateTimeOpen:    $dateTimeOpen,'
        'dateTimeClose:    $dateTimeClose,    isOpen:    $isOpen,'
        'cashTheoreticalAmount:    $cashTheoreticalAmount,    creditCardAmount:    $creditCardAmount,'
        'handPayAmount:    $handPayAmount,    success:    $success,    '
        'errorCode:    $errorCode}';
  }
}
