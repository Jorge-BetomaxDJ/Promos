import 'dart:convert';

import 'package:http/http.dart';

import '../util.dart';

class LoginService {


  Future<Response?> loginV(
      String telefono, String password, String deviceToken) async {
    var url = Uri.parse(Util.URL_BASE);
    String token = Util.TOKEN;

    String _body = '''
      <soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:prom="http://Promos.CashFlow.com/">
       <soapenv:Header/>
       <soapenv:Body>
          <prom:Login>
             <prom:Data>
                <prom:UserName>''' +
        telefono +
        '''</prom:UserName>
                <prom:PassWord>''' +
        password +
        '''</prom:PassWord>
                <prom:Token>''' +
        token +
        '''</prom:Token>
             </prom:Data>
          </prom:Login>
       </soapenv:Body>
    </soapenv:Envelope>
    ''';

    //print(_body);
    try {
      final response = await post(url,
          headers: {
            "Content-Type": "text/xml; charset=utf-8",
            "Content-Length": utf8.encode(_body).length.toString(),
            "SOAPAction": "http://Promos.CashFlow.com/Login"
          },
          body: utf8.encode(_body));

      //print(response.statusCode);
      //print(response.body.toString());

      return response;
    } catch (e) {
      print(e);
      return null;
    }
  }
}
