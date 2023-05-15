import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart';

import '../util.dart';

class ReportDailyService {
  Future<Response?> reportDailyService(String userName, String password,
      String dateTimeStart, String dateTimeEnd) async {
    var url = Uri.parse(Util.URL_BASE);
    String token = Util.TOKEN;

    String body =
        '''      <soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:prom="http://Promos.CashFlow.com/">
       <soapenv:Header/>
       <soapenv:Body>
    <prom:Report_DailySettlement_By_DateRange>
      <prom:Data>
        <prom:UserName>$userName</pr</prom:UserName>
        <prom:PassWord>$password</prom:PassWord>
        <prom:Token>$token</prom:Token>
      </prom:Data>
      <prom:DateTimeStart>$dateTimeStart</prom:DateTimeStart>
      <prom:DateTimeEnd>$dateTimeEnd</prom:DateTimeEnd>
    </prom:Report_DailySettlement_By_DateRange>
   </soapenv:Body>
    </soapenv:Envelope>
    ''';

    //print(_body);
    try {
      final response = await post(url,
          headers: {
            "Content-Type": "text/xml; charset=utf-8",
            "Content-Length": utf8.encode(body).length.toString(),
            "SOAPAction":
                "http://Promos.CashFlow.com/Report_DailySettlement_By_DateRange"
          },
          body: utf8.encode(body));

      return response;
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return null;
    }
  }
}
