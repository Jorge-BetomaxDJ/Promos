import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart';

import '../util.dart';

class UpdateCashierSessionService {
  Future<Response?> updateCashierSession(
      String userName,
      String password,
      String sessionID,
      String openAmount,
      String folioSerie,
      String folioStarNumber) async {
    var url = Uri.parse(Util.URL_BASE);
    String token = Util.TOKEN;

    // ignore: prefer_interpolation_to_compose_strings
    String body = '''     
       <soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:prom="http://Promos.CashFlow.com/">
       <soapenv:Header/>
       <soapenv:Body>
          <prom:UpdateCashierSession>
             <!--Optional:-->
             <prom:Data>
                <!--Optional:-->
                <prom:LoginData>
                   <!--Optional:-->
                   <prom:UserName>''' + userName + '''</prom:UserName>
                   <!--Optional:-->
                   <prom:PassWord>'''+ password + '''</prom:PassWord>
                   <!--Optional:-->
                   <prom:Token>''' + token + '''</prom:Token>
                </prom:LoginData>
                <prom:SessionID>''' + sessionID + '''</prom:SessionID>
                <prom:OpenAmount>''' + openAmount + '''</prom:OpenAmount>
                <!--Optional:-->
                <prom:FolioSerie>''' + folioSerie + '''</prom:FolioSerie>
                <prom:FolioStartNumber>''' + folioStarNumber + '''</prom:FolioStartNumber>
             </prom:Data>
          </prom:UpdateCashierSession>
       </soapenv:Body>
       </soapenv:Envelope>
    ''';

    if (kDebugMode) {
      print("BODY: ----------");
      print(body);
      print("BODY: ---------- FIN");
    }

    try {
      final response = await post(url,
          headers: {
            "Content-Type": "text/xml; charset=utf-8",
            "Content-Length": utf8.encode(body).length.toString(),
            "SOAPAction": "http://Promos.CashFlow.com/UpdateCashierSession"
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
