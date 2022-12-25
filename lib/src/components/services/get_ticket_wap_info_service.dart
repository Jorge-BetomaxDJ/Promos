import 'dart:convert';

import 'package:http/http.dart';

import '../util.dart';

class GetTicketWAPInfo{
  Future<Response?> getTicketWAPInfo(
      String ticketNumber) async {
    var url = Uri.parse(Util.URL_BASE);

    String _body = '''
      <soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:prom="http://Promos.CashFlow.com/">
       <soapenv:Header/>
       <soapenv:Body>
        <prom:GetTicketWAPInfo>
          <prom:TicketNumber>''' +ticketNumber + '''</prom:TicketNumber>
        </prom:GetTicketWAPInfo>
       </soapenv:Body>
    </soapenv:Envelope>
    ''';

    //print(_body);
    try {
      final response = await post(url,
          headers: {
            "Content-Type": "text/xml; charset=utf-8",
            "Content-Length": utf8.encode(_body).length.toString(),
            "SOAPAction": "http://Promos.CashFlow.com/GetTicketWAPInfo"
          },
          body: utf8.encode(_body));


      return response;
    } catch (e) {
      print(e);
      return null;
    }
  }
}