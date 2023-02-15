import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart';

import '../util.dart';

class GetLastTop10TicketCreatesService{
  Future<Response?> getLastTop10TicketCreates(
      String userName, String password) async {
    var url = Uri.parse(Util.URL_BASE);
    String token = Util.TOKEN;

    String body = '''      <soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:prom="http://Promos.CashFlow.com/">
       <soapenv:Header/>
       <soapenv:Body>
          <prom:GetLastTop10TicketCreates>
            <prom:Data>
              <prom:UserName>$userName</prom:UserName>
              <prom:PassWord>$password</prom:PassWord>
              <prom:Token>$token</prom:Token>
            </prom:Data>
          </prom:GetLastTop10TicketCreates>
        </soapenv:Body>
    </soapenv:Envelope>
    ''';

    //print(_body);
    try {
      final response = await post(url,
          headers: {
            "Content-Type": "text/xml; charset=utf-8",
            "Content-Length": utf8.encode(body).length.toString(),
            "SOAPAction": "http://Promos.CashFlow.com/GetLastTop10TicketCreates"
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