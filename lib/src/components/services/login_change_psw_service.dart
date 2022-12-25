import 'dart:convert';

import 'package:http/http.dart';

import '../util.dart';

class LoginChangePswService{
  Future<Response?> loginChangePsw(
      String userName, String password,
      String newPassword
      ) async {
    var url = Uri.parse(Util.URL_BASE);
    String token = Util.TOKEN;

    String _body = '''
      <soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:prom="http://Promos.CashFlow.com/">
       <soapenv:Header/>
       <soapenv:Body>
        <prom:LoginChangePsw>
          <prom:Data>
            <prom:UserName>''' +userName+ '''</prom:UserName>
            <prom:OldPassWord>''' +password+ '''</prom:OldPassWord>
            <prom:NewPassWord>''' +newPassword+ '''</prom:NewPassWord>
            <prom:Token>''' +token+ '''</prom:Token>
          </prom:Data>
        </prom:LoginChangePsw>
      </soapenv:Body>
    </soapenv:Envelope>
    ''';

    //print(_body);
    try {
      final response = await post(url,
          headers: {
            "Content-Type": "text/xml; charset=utf-8",
            "Content-Length": utf8.encode(_body).length.toString(),
            "SOAPAction": "http://Promos.CashFlow.com/LoginChangePsw"
          },
          body: utf8.encode(_body));


      return response;
    } catch (e) {
      print(e);
      return null;
    }
  }
}