//import 'dart:convert';

//List<ChangeTicketExpiraDateStrigResult> changeTicketExpiraDateStrigResultFromJson(String str) => List<ChangeTicketExpiraDateStrigResult>.from(json.decode(str).map((x) => ChangeTicketExpiraDateStrigResult.fromJson(x)));

//String changeTicketExpiraDateStrigResultToJson(List<ChangeTicketExpiraDateStrigResult> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ChangeTicketExpiraDateStrigResult {
  ChangeTicketExpiraDateStrigResult({
    this.changeTicketExpirtationDateStringResult,
  });

  late bool? changeTicketExpirtationDateStringResult;

  factory ChangeTicketExpiraDateStrigResult.fromJson(Map<String, dynamic> json) => ChangeTicketExpiraDateStrigResult(
    changeTicketExpirtationDateStringResult: json["ChangeTicketExpirtationDateStringResult"].toLowerCase() == 'true',
  );

  Map<String, dynamic> toJson() => {
    "ChangeTicketExpirtationDateStringResult": changeTicketExpirtationDateStringResult,
  };
  @override
  String toString() {
    return 'ChangeTicketExpiraDateStrigResult{changeTicketExpirtationDateStringResult: $changeTicketExpirtationDateStringResult}';
  }
}
