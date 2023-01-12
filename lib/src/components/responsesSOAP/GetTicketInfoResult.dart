class GetTicketInfoResult {
  GetTicketInfoResult({
    required this.ticketId,
    required this.ticketNumber,
    required this.idTicketType,
    required this.dateTimeCreate,
    required this.ticketAmount,
    required this.amountCurrentBalance,
    required this.deteTimeExpiration,
    required this.ticketStatus,
    required this.ticketStatusName,
    required this.lastSlotValidation,
    required this.dateTimeCashierPaid,
    required this.cashierSessionIdPaid,
    required this.errorCode,
    required this.errorMessage,
    //required this.wap,
    required this.titulo,
    required this.local,
    required this.headerText,
    required this.footerText,
    required this.legalText,
    required this.userName,
    required this.devolutionAmount,
    required this.winAmount,
    required this.payableAmount,
    required this.relatedCode,
    required this.payableAmountWap,
    required this.idCageCreate,
    required this.lastSlotSerialNumberValidation,
    required this.nuc,
    required this.folioSerie,
    required this.folioNumber,
  });

  String ticketId;
  String? ticketNumber;
  String idTicketType;
  DateTime dateTimeCreate;
  String ticketAmount;
  String amountCurrentBalance;
  DateTime deteTimeExpiration;
  String ticketStatus;
  String? ticketStatusName;
  String? lastSlotValidation;
  DateTime dateTimeCashierPaid;
  String cashierSessionIdPaid;
  int errorCode;
  String? errorMessage;
  //Wap wap;
  String? titulo;
  String? local;
  String? headerText;
  String? footerText;
  String? legalText;
  String? userName;
  String devolutionAmount;
  String winAmount;
  String payableAmount;
  String? relatedCode;
  String payableAmountWap;
  String? idCageCreate;
  String? lastSlotSerialNumberValidation;
  String? nuc;
  String? folioSerie;
  String? folioNumber;

  factory GetTicketInfoResult.fromJson(Map<String, dynamic> json) => GetTicketInfoResult(
    ticketId: json["TicketID"],
    ticketNumber: json["TicketNumber"],
    idTicketType: json["IDTicketType"],
    dateTimeCreate: DateTime.parse(json["DateTimeCreate"]),
    ticketAmount: json["TicketAmount"],
    amountCurrentBalance: json["AmountCurrentBalance"],
    deteTimeExpiration: DateTime.parse(json["DeteTimeExpiration"]),
    ticketStatus: json["TicketStatus"],
    ticketStatusName: json["TicketStatusName"],
    lastSlotValidation: json["LastSlotValidation"],
    dateTimeCashierPaid: DateTime.parse(json["DateTimeCashierPaid"]),
    cashierSessionIdPaid: json["CashierSessionIDPaid"],
    errorCode: int.parse(json["ErrorCode"]),
    errorMessage: json["ErrorMessage"],
    //wap: Wap.fromJson(json["WAP"]),
    titulo: json["Titulo"],
    local: json["Local"],
    headerText: json["HeaderText"],
    footerText: json["FooterText"],
    legalText: json["LegalText"],
    userName: json["UserName"],
    devolutionAmount: json["DevolutionAmount"],
    winAmount: json["WinAmount"],
    payableAmount: json["PayableAmount"],
    relatedCode: json["RelatedCode"],
    payableAmountWap: json["PayableAmountWAP"],
    idCageCreate: json["IDCageCreate"],
    lastSlotSerialNumberValidation: json["LastSlotSerialNumberValidation"],
    nuc: json["NUC"],
    folioSerie: json["FolioSerie"],
    folioNumber: json["FolioNumber"],
  );

  Map<String, dynamic> toJson() => {
    "TicketID": ticketId,
    "TicketNumber": ticketNumber,
    "IDTicketType": idTicketType,
    "DateTimeCreate": dateTimeCreate.toIso8601String(),
    "TicketAmount": ticketAmount,
    "AmountCurrentBalance": amountCurrentBalance,
    "DeteTimeExpiration": deteTimeExpiration.toIso8601String(),
    "TicketStatus": ticketStatus,
    "TicketStatusName": ticketStatusName,
    "LastSlotValidation": lastSlotValidation,
    "DateTimeCashierPaid": dateTimeCashierPaid.toIso8601String(),
    "CashierSessionIDPaid": cashierSessionIdPaid,
    "ErrorCode": errorCode,
    "ErrorMessage": errorMessage,
    //"WAP": wap.toJson(),
    "Titulo": titulo,
    "Local": local,
    "HeaderText": headerText,
    "FooterText": footerText,
    "LegalText": legalText,
    "UserName": userName,
    "DevolutionAmount": devolutionAmount,
    "WinAmount": winAmount,
    "PayableAmount": payableAmount,
    "RelatedCode": relatedCode,
    "PayableAmountWAP": payableAmountWap,
    "IDCageCreate": idCageCreate,
    "LastSlotSerialNumberValidation": lastSlotSerialNumberValidation,
    "NUC": nuc,
    "FolioSerie": folioSerie,
    "FolioNumber": folioNumber,
  };
}

/*
class Wap {
  Wap({
    required this.wapItem,
  });

  List<dynamic> wapItem;

  factory Wap.fromJson(Map<String, dynamic> json) => Wap(
    wapItem: List<dynamic>.from(json["WAP_Item"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "WAP_Item": List<dynamic>.from(wapItem.map((x) => x)),
  };
}

class WapItemClass {
  WapItemClass({
    required this.key,
    required this.level,
    required this.amount,
  });

  int key;
  int level;
  int amount;

  factory WapItemClass.fromJson(Map<String, dynamic> json) => WapItemClass(
    key: json["key"],
    level: json["Level"],
    amount: json["Amount"],
  );

  Map<String, dynamic> toJson() => {
    "key": key,
    "Level": level,
    "Amount": amount,
  };
}
 */
