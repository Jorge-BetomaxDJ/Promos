import 'dart:convert';

import 'package:http/http.dart';

import '../util.dart';

class CloseCashierSessionService{
  Future<Response?> closeCashierSession(
  String userName, String password, String  sessionID,
  String cashAmountAmount, String creditCardAmount,
  String handPayAmount) async {
  var url = Uri.parse(Util.URL_BASE);
  String token = Util.TOKEN;


  // ignore: prefer_interpolation_to_compose_strings
  String _body = '''     
  <soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:prom="http://Promos.CashFlow.com/">
   <soapenv:Header/>
   <soapenv:Body>
      <prom:CloseCashierSession>
         <!--Optional:-->
         <prom:data>
            <!--Optional:-->
            <prom:LoginData>
               <!--Optional:-->
               <prom:UserName>'''+userName+'''</prom:UserName>
               <!--Optional:-->
               <prom:PassWord>'''+password+'''</prom:PassWord>
               <!--Optional:-->
               <prom:Token>'''+token+'''</prom:Token>
            </prom:LoginData>
            <prom:SessionID>'''+sessionID+'''</prom:SessionID>
            <prom:CashAmountAmount>'''+cashAmountAmount+'''</prom:CashAmountAmount>
            <prom:CreditCardAmount>'''+creditCardAmount+'''</prom:CreditCardAmount>
            <prom:HandPayAmount>'''+handPayAmount+'''</prom:HandPayAmount>
         </prom:data>
      </prom:CloseCashierSession>
   </soapenv:Body>
</soapenv:Envelope>
    ''';

  print("BODY: ----------");
  print(_body);
  print("BODY: ---------- FIN");
  try {
  final response = await post(url,
  headers: {
  "Content-Type": "text/xml; charset=utf-8",
  "Content-Length": utf8.encode(_body).length.toString(),
  "SOAPAction": "http://Promos.CashFlow.com/CloseCashierSession"
  },
  body: utf8.encode(_body));


  return response;
  } catch (e) {
    print(e);
  return null;
  }
}
}