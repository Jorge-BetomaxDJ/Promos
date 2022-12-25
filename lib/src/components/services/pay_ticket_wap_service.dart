import 'dart:convert';

import 'package:http/http.dart';

import '../util.dart';

class PayTicketWAPService{
  Future<Response?> PayTicketWAP(
      String userName, String password,String sessionId,
      String ticketNumber, String validationCode, String ticketID
      ) async {
    var url = Uri.parse(Util.URL_BASE);
    String token = Util.TOKEN;

    String _body = '''
      <soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:prom="http://Promos.CashFlow.com/">
       <soapenv:Header/>
         <soapenv:Body>
            <prom:PayTicketWAP>
              <prom:Data>
                <prom:UserName>''' +userName + '''</prom:UserName>
                <prom:PassWord>''' +password + '''</prom:PassWord>
                <prom:Token>''' +token + '''</prom:Token>
                <prom:SessionID>''' + sessionId + '''</prom:SessionID>
                <prom:TicketID>''' +ticketID + '''</prom:TicketID>
                <prom:TicketNumber>''' +ticketNumber + '''</prom:TicketNumber>
                <prom:ValidationCode>''' +validationCode + '''</prom:ValidationCode>
              </prom:Data>
            </prom:PayTicketWAP>
          </soapenv:Body>
    </soapenv:Envelope>
    ''';

    //print(_body);
    try {
      final response = await post(url,
          headers: {
            "Content-Type": "text/xml; charset=utf-8",
            "Content-Length": utf8.encode(_body).length.toString(),
            "SOAPAction": "http://Promos.CashFlow.com/PayTicketWAP"
          },
          body: utf8.encode(_body));


      return response;
    } catch (e) {
      print(e);
      return null;
    }
  }
}