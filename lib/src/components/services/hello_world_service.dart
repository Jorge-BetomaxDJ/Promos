import 'dart:convert';

import 'package:http/http.dart';

import '../util.dart';

class HelloWorldService{
  Future<Response?> helloWorld() async {
    var url = Uri.parse(Util.URL_BASE);

    String body =
    '''     <soap:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <HelloWorld xmlns="http://Promos.CashFlow.com/" />
  </soap:Body>
</soap:Envelope>
    ''';

    //print(_body);
    try {
      final response = await post(url,
          headers: {
            "Content-Type": "text/xml; charset=utf-8",
            "Content-Length": utf8.encode(body).length.toString(),
            "SOAPAction": "http://Promos.CashFlow.com/HelloWorld"
          },
          body: utf8.encode(body));


      return response;
    } catch (e) {
      return null;
    }
  }
}