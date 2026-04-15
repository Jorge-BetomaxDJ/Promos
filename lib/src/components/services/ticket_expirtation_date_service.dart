import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart';

import '../util.dart';

class ChangeTicketExpirtationDateService{
  Future<Response?> changeTicketExpirtation(
      String userName, String password,
      String ticketNumber,/*DateTime*/String  expirationDate) async {
    var url = Uri.parse(Util.URL_BASE);
    String token = Util.TOKEN;

    String body = '''    <soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:prom="http://Promos.CashFlow.com/">
       <soapenv:Header/>
       <soapenv:Body>
          <prom:ChangeTicketExpirtationDate">
            <prom:Data>
              <prom:UserName> $userName</prom:UserName>
              <prom:PassWord>$password</prom:PassWord>
              <prom:Token>$token</prom:Token>
      </prom:Data>
      <prom:TicketNumber>$ticketNumber</prom:TicketNumber>
      <prom:ExpirationDAte>$expirationDate</prom:ExpirationDAte> <!-- !Ver formato !  -->
    </prom:ChangeTicketExpirtationDate>
  </soapenv:Body>
</soapenv:Envelope>
    ''';

    //print(_body);
    try {
      final response = await post(url,
          headers: {
            "Content-Type": "text/xml; charset=utf-8",
            "Content-Length": utf8.encode(body).length.toString(),
            "SOAPAction": "http://Promos.CashFlow.com/ChangeTicketExpirtationDate"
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