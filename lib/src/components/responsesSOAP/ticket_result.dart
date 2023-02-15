//List<CreateNewTicketResult> createNewTicketResultFromJson(String str) => List<CreateNewTicketResult>.from(json.decode(str).map((x) => CreateNewTicketResult.fromJson(x)));

//String createNewTicketResultToJson(List<CreateNewTicketResult> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class CreateNewTicketResult {
  CreateNewTicketResult({
    this.ticketId,
    this.ticketNumber,
    this.dateTimeCreate,
    this.ticketAmount,
    this.ticketType,
    this.dateTimeExpiration,
    this.errorCode,
    this.errorMessage,
    this.titulo,
    this.local,
    this.headerText,
    this.footerText,
    this.legalText,
    this.userName,
    this.idCageCreate,
    this.nuc,
    this.folioSerie,
    this.folioNumber,
    this.amountPaid,
    this.dateTimeCashierPaid,
  });

  late String? ticketId;
  late String? ticketNumber;
  late String? dateTimeCreate;
  late int? ticketAmount;
  late int? ticketType;
  late String? dateTimeExpiration;
  late int? errorCode;
  late String? errorMessage;
  late String? titulo;
  late String? local;
  late String? headerText;
  late String? footerText;
  late String? legalText;
  late String? userName;
  late String? idCageCreate;
  late String? nuc;
  late String? folioSerie;
  late String? folioNumber;
  late int? amountPaid;
  late String? dateTimeCashierPaid;

  factory CreateNewTicketResult.fromJson(Map<String, dynamic> json) => CreateNewTicketResult(
    ticketId: json["TicketID"],
    ticketNumber: json["TicketNumber"],
    dateTimeCreate: json["DateTimeCreate"],
    ticketAmount: int.parse(json["TicketAmount"] ?? "0"),
    ticketType: int.parse(json["TicketType"] ?? "0"),
    dateTimeExpiration: json["DateTimeExpiration"],
    errorCode: int.parse(json["ErrorCode"]),
    errorMessage: json["ErrorMessage"],
    titulo: json["Titulo"],
    local: json["Local"],
    headerText: json["HeaderText"],
    footerText: json["FooterText"],
    legalText: json["LegalText"],
    userName: json["UserName"],
    idCageCreate: json["IDCageCreate"],
    nuc: json["NUC"],
    folioSerie: json["FolioSerie"],
    folioNumber: json["FolioNumber"],
    amountPaid: int.parse(json["AmountPaid"] ?? "0"),
    dateTimeCashierPaid: json["DateTimeCashierPaid"],
  );

  Map<String, dynamic> toJson() => {
    "TicketID": ticketId,
    "TicketNumber": ticketNumber,
    "DateTimeCreate": dateTimeCreate,
    "TicketAmount": ticketAmount,
    "TicketType": ticketType,
    "DateTimeExpiration": dateTimeExpiration,
    "ErrorCode": errorCode,
    "ErrorMessage": errorMessage,
    "Titulo": titulo,
    "Local": local,
    "HeaderText": headerText,
    "FooterText": footerText,
    "LegalText": legalText,
    "UserName": userName,
    "IDCageCreate": idCageCreate,
    "NUC": nuc,
    "FolioSerie": folioSerie,
    "FolioNumber": folioNumber,
  };

  @override
  String toString() {
    return 'CreateNewTicketResult{		ticketId:	$ticketId,ticketNumber:    $ticketNumber,dateTimeCreate:    $dateTimeCreate,ticketAmount:    $ticketAmount,ticketType:    $ticketType,    dateTimeExpiration:    $dateTimeExpiration,    errorCode:    $errorCode,    errorMessage:    $errorMessage,    titulo:    $titulo,    local:    $local,    headerText:    $headerText,    footerText:    $footerText,    legalText:    $legalText,    userName:    $userName,    idCageCreate:    $idCageCreate,    nuc:    $nuc,    folioSerie:    $folioSerie,    folioNumbe:    $folioNumber}';
  }

}
