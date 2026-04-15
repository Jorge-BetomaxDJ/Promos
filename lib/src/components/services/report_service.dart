// ignore_for_file: file_names

import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart';

import '../util.dart';

class ReportService {
  Future<Response?> reportLiquidacionTenderoService(
      String userName, String password, String fecha) async {
    var url = Uri.parse(Util.URL_BASE);
    String token = Util.TOKEN;

    String body = '''
        <soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:prom="http://Promos.CashFlow.com/">
         <soapenv:Header/>
         <soapenv:Body>
            <prom:Report_LiquidacionTendero>
               <prom:Data>
                  <prom:UserName>$userName</prom:UserName>
                  <prom:PassWord>$password</prom:PassWord>
                  <prom:Token>$token</prom:Token>
               </prom:Data>
               <prom:BusinessDay>$fecha</prom:BusinessDay>
            </prom:Report_LiquidacionTendero>
         </soapenv:Body>
      </soapenv:Envelope>
    ''';

    //print(_body);
    try {
      final response = await post(url,
          headers: {
            "Content-Type": "text/xml; charset=utf-8",
            "Content-Length": utf8.encode(body).length.toString(),
            "SOAPAction": "http://Promos.CashFlow.com/Report_LiquidacionTendero"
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

  Future<Response?> reportProductDetailService(
      String userName, String password) async {
    var url = Uri.parse(Util.URL_BASE);
    String token = Util.TOKEN;

    String body = '''
        <soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:prom="http://Promos.CashFlow.com/">
         <soapenv:Header/>
         <soapenv:Body>
            <prom:Report_ProductDetail>
               <prom:Data>
                  <prom:UserName>$userName</prom:UserName>
                  <prom:PassWord>$password</prom:PassWord>
                  <prom:Token>$token</prom:Token>
               </prom:Data>
            </prom:Report_ProductDetail>
         </soapenv:Body>
      </soapenv:Envelope>
    ''';

    //print(_body);
    try {
      final response = await post(url,
          headers: {
            "Content-Type": "text/xml; charset=utf-8",
            "Content-Length": utf8.encode(body).length.toString(),
            "SOAPAction": "http://Promos.CashFlow.com/Report_ProductDetail"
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

  Future<Response?> reportProductDetailTicketService(
      String userName, String password, String fecha) async {
    var url = Uri.parse(Util.URL_BASE);
    String token = Util.TOKEN;

    String body = '''
    <soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:prom="http://Promos.CashFlow.com/">
   <soapenv:Header/>
   <soapenv:Body>
      <prom:Report_ProductDetail_Ticket>
         <!--Optional:-->
         <prom:Data>
            <!--Optional:-->
            <prom:UserName>$userName</prom:UserName>
            <!--Optional:-->
            <prom:PassWord>$password</prom:PassWord>
            <!--Optional:-->
            <prom:Token>$token</prom:Token>
         </prom:Data>
         <prom:BusinessDay>$fecha</prom:BusinessDay>
      </prom:Report_ProductDetail_Ticket>
   </soapenv:Body>
</soapenv:Envelope>
    ''';

    //print(_body);
    try {
      final response = await post(url,
          headers: {
            "Content-Type": "text/xml; charset=utf-8",
            "Content-Length": utf8.encode(body).length.toString(),
            "SOAPAction":
                "http://Promos.CashFlow.com/Report_ProductDetail_Ticket"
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

  Future<Response?> reportDailyService(String userName, String password,
      String dateTimeStart, String dateTimeEnd) async {
    var url = Uri.parse(Util.URL_BASE);
    String token = Util.TOKEN;

    String body =
        '''      <soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:prom="http://Promos.CashFlow.com/">
       <soapenv:Header/>
       <soapenv:Body>
    <prom:Report_DailySettlement_By_DateRange>
      <prom:Data>
        <prom:UserName>$userName</pr</prom:UserName>
        <prom:PassWord>$password</prom:PassWord>
        <prom:Token>$token</prom:Token>
      </prom:Data>
      <prom:DateTimeStart>$dateTimeStart</prom:DateTimeStart>
      <prom:DateTimeEnd>$dateTimeEnd</prom:DateTimeEnd>
    </prom:Report_DailySettlement_By_DateRange>
   </soapenv:Body>
    </soapenv:Envelope>
    ''';

    //print(_body);
    try {
      final response = await post(url,
          headers: {
            "Content-Type": "text/xml; charset=utf-8",
            "Content-Length": utf8.encode(body).length.toString(),
            "SOAPAction":
                "http://Promos.CashFlow.com/Report_DailySettlement_By_DateRange"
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
