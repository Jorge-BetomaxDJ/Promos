import 'dart:convert';

import 'package:http/http.dart';

import '../util.dart';

class OpenCashierSessionService{
  Future<Response?> penCashierSession(
      String userName, String password,
      String openAmount, String folioSerie, String folioStartNumber
      ) async {
    var url = Uri.parse(Util.URL_BASE);
    String token = Util.TOKEN;

    String _body = '''
      <soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:prom="http://Promos.CashFlow.com/">
       <soapenv:Header/>
       <soapenv:Body>
          <prom:OpenCashierSession>
            <prom:Data>
              <prom:LoginData>
                <prom:UserName>''' +userName + '''</prom:UserName>
                <prom:PassWord>''' +password +  '''</prom:PassWord>
                <prom:Token>''' +token + '''</prom:Token>
              </prom:LoginData>
              <prom:OpenAmount>''' +openAmount+ '''</prom:OpenAmount>
              <prom:FolioSerie>''' +folioSerie+ '''</prom:FolioSerie>
              <prom:FolioStartNumber>''' +folioStartNumber+ ''' </prom:FolioStartNumber>
            </prom:Data>
          </prom:OpenCashierSession>
        </soapenv:Body>
    </soapenv:Envelope>
    ''';

    print(_body);
    try {
      final response = await post(url,
          headers: {
            "Content-Type": "text/xml; charset=utf-8",
            "Content-Length": utf8.encode(_body).length.toString(),
            "SOAPAction": "http://Promos.CashFlow.com/OpenCashierSession"
          },
          body: utf8.encode(_body));
      print(response.statusCode);
      print(response.body.toString());
      return response;
    } catch (e) {
      print(e);
      return null;
    }
  }
}