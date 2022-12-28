// To parse this JSON data, do
//
//     final changeTicketExpiraDateResult = changeTicketExpiraDateResultFromJson(jsonString);

//import 'dart:convert';

//List<ChangeTicketExpiraDateResult> changeTicketExpiraDateResultFromJson(String str) => List<ChangeTicketExpiraDateResult>.from(json.decode(str).map((x) => ChangeTicketExpiraDateResult.fromJson(x)));

//String changeTicketExpiraDateResultToJson(List<ChangeTicketExpiraDateResult> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ChangeTicketExpiraDateResult {
  ChangeTicketExpiraDateResult({
    this.changeTicketExpirtationDateResult,
  });

  late bool? changeTicketExpirtationDateResult;

  factory ChangeTicketExpiraDateResult.fromJson(Map<String, dynamic> json) => ChangeTicketExpiraDateResult(
    changeTicketExpirtationDateResult: json["ChangeTicketExpirtationDateResult"].toLowerCase() == 'true',
  );

  Map<String, dynamic> toJson() => {
    "ChangeTicketExpirtationDateResult": changeTicketExpirtationDateResult,
  };

@override
  String toString() {
    return 'ChangeTicketExpiraDateResult{changeTicketExpirtationDateResult: $changeTicketExpirtationDateResult}';
  }
}
