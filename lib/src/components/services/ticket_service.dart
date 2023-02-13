import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart';

import '../util.dart';

class TicketService {
  Future<Response?> crearTicket(
      String userName, String password, String sessionId, String monto) async {
    var url = Uri.parse(Util.URL_BASE);
    String token = Util.TOKEN;

    String body =
        '''     <soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:prom="http://Promos.CashFlow.com/">
   <soapenv:Header/>
   <soapenv:Body>
      <prom:CreateNewTicket>
         <!--Optional:-->
         <prom:Data>
            <!--Optional:-->
            <prom:UserName> $userName</prom:UserName>
            <!--Optional:-->
            <prom:PassWord>$password</prom:PassWord>
            <!--Optional:-->
            <prom:Token>$token</prom:Token>
            <prom:SessionID>$sessionId</prom:SessionID>
            <prom:Amount>$monto</prom:Amount>
            <prom:TicketType>1</prom:TicketType>
         </prom:Data>
      </prom:CreateNewTicket>
   </soapenv:Body>
</soapenv:Envelope>
    ''';

    //print(_body);
    try {
      final response = await post(url,
          headers: {
            "Content-Type": "text/xml; charset=utf-8",
            "Content-Length": utf8.encode(body).length.toString(),
            "SOAPAction": "http://Promos.CashFlow.com/CreateNewTicket"
          },
          body: utf8.encode(body));

      //print(response.statusCode);
      //print(response.body.toString());

      return response;
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return null;
    }
  }
}
