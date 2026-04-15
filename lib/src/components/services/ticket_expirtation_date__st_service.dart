import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart';

import '../util.dart';

class ChangeTicketExpirtationDateStringService{
  Future<Response?> changeTicketExpirtationString(
      String userName, String password,
      String ticketNumber,/*DateTime*/ String expirationDate) async {
    var url = Uri.parse(Util.URL_BASE);
    String token = Util.TOKEN;

    String body ='''      <soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:prom="http://Promos.CashFlow.com/">
       <soapenv:Header/>
       <soapenv:Body>
    <prom:ChangeTicketExpirtationDateString>
      <prom:Data>
        <prom:UserName>$userName</prom:UserName>
        <prom:PassWord>$password</prom:PassWord>
        <prom:Token>$token</prom:Token>
      </prom:Data>
      <prom:TicketNumber>$ticketNumber</prom:TicketNumber>
      <prom:ExpirationDAte>$expirationDate</prom:ExpirationDAte>
    </prom:ChangeTicketExpirtationDateString>
  </soapenv:Body>
</soapenv:Envelope>
    ''';

    //print(_body);
    try {
      final response = await post(url,
          headers: {
            "Content-Type": "text/xml; charset=utf-8",
            "Content-Length": utf8.encode(body).length.toString(),
            "SOAPAction": "http://Promos.CashFlow.com/ChangeTicketExpirtationDateString"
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