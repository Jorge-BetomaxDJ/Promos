// ignore_for_file: non_constant_identifier_names

import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart';

import '../util.dart';

class GetCashierSessionInfoService{
  Future<Response?> GetCashierSessionInfo(
      String userName, String password,
     String sessionId) async {
    var url = Uri.parse(Util.URL_BASE);
    String token = Util.TOKEN;

    String body = '''      <soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:prom="http://Promos.CashFlow.com/">
       <soapenv:Header/>
       <soapenv:Body>
    <prom:GetCashierSessionInfo>
      <prom:Data>
        <prom:UserName>$userName</prom:UserName>
        <prom:PassWord>$password</prom:PassWord>
        <prom:Token>$token</prom:Token>
      </prom:Data>
      <prom:SessionID>$sessionId</prom:SessionID>
    </prom:GetCashierSessionInfo>
  </soapenv:Body>
</soapenv:Envelope>
    ''';

    //print(_body);
    try {
      final response = await post(url,
          headers: {
            "Content-Type": "text/xml; charset=utf-8",
            "Content-Length": utf8.encode(body).length.toString(),
            "SOAPAction": "http://Promos.CashFlow.com/GetCashierSessionInfo"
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