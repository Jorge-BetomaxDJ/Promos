// ignore_for_file: non_constant_identifier_names, file_names

import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';
import 'package:xml/xml.dart';
import 'package:xml2json/xml2json.dart';

import '../components/responsesSOAP/GetLastTop10TicketCreatesResult.dart';
import '../components/services/get_las10_ticket_creates_service.dart';
import '../components/util.dart';
import '../constants.dart';
import 'footer.dart';

class Ultimos10 extends StatefulWidget {
  const Ultimos10({super.key});

  @override
  State<StatefulWidget> createState() {
    return Ultimos10State();
  }
}

class Ultimos10State extends State<Ultimos10> {
  final folioTEC = TextEditingController();
  String errorQR = "";

  late bool _successConsultaTicket = false;
  late GetLastTop10TicketCreatesResult getTicketInfoResult =
      GetLastTop10TicketCreatesResult();
  final ScrollController _controller = ScrollController();
  late List<String> listaEncabezados = ["1", "2"];
  late var listaTabla = [];

  @override
  void initState() {
    _consultarTickets();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kColorBody,
      appBar: AppBar(
        title: const Text('ULTIMOS 10'),
        backgroundColor: kColorHead,
      ),
      body: SingleChildScrollView(
        controller: _controller,
        child: Column(
          children: [
            Center(
              child: Container(
                width: 80.0.w,
                //height: 80.0.h,
                padding: EdgeInsets.only(top: 1.0.h),
                alignment: Alignment.topCenter,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    const SizedBox(
                      height: 20,
                    ),
                    Visibility(
                      visible: _successConsultaTicket,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          SingleChildScrollView(
                            physics: const BouncingScrollPhysics(),
                            scrollDirection: Axis.horizontal,
                            child: DataTable(
                              sortAscending: true,
                              sortColumnIndex: 3,
                              columns: const [
                                //DataColumn(label: Text("")),
                                //DataColumn(label: Text("")),

                                DataColumn(
                                    label: Text("TicketNumber",
                                        style: TextStyle(
                                          fontSize: 24,
                                          color: kColorWhite,
                                        ))),
                                DataColumn(
                                    label: Text("DatetimeCreate",
                                        style: TextStyle(
                                          fontSize: 24,
                                          color: kColorWhite,
                                        ))),
                                DataColumn(
                                    label: Text("CurrentStatusName",
                                        style: TextStyle(
                                          fontSize: 24,
                                          color: kColorWhite,
                                        ))),
                                DataColumn(
                                    label: Text("Amount",
                                        style: TextStyle(
                                          fontSize: 24,
                                          color: kColorWhite,
                                        ))),
                                DataColumn(
                                    label: Text("AmountCurrentBalance",
                                        style: TextStyle(
                                          fontSize: 24,
                                          color: kColorWhite,
                                        ))),
                                DataColumn(
                                    label: Text("AmountCashierPaid",
                                        style: TextStyle(
                                          fontSize: 24,
                                          color: kColorWhite,
                                        ))),
                                DataColumn(
                                    label: Text("Area",
                                        style: TextStyle(
                                          fontSize: 24,
                                          color: kColorWhite,
                                        ))),
                              ],
                              /*
                                columns: listaEncabezados // Loops through dataColumnText, each iteration assigning the value to element
                                    .map(
                                  ((element) =>
                                      DataColumn(label: Text(element)) //Extracting from Map element the value
                                  ),
                                ).toList(),
                                 */
                              rows:
                                  listaTabla // Loops through dataColumnText, each iteration assigning the value to element
                                      .map(
                                        ((element) => DataRow(
                                              cells: <DataCell>[
                                                DataCell(Text(
                                                    element.ticketNumber,
                                                    style: TextStyle(
                                                      fontSize: 16.0.sp,
                                                      color: kColorWhite,
                                                    ))), //Extracting from Map element the value
                                                DataCell(Text(
                                                    element.datetimeCreate
                                                        .toString(),
                                                    style: TextStyle(
                                                      fontSize: 16.0.sp,
                                                      color: kColorWhite,
                                                    ))),
                                                DataCell(Text(
                                                    element.currentStatusName
                                                        .toString(),
                                                    style: TextStyle(
                                                      fontSize: 16.0.sp,
                                                      color: kColorWhite,
                                                    ))),
                                                DataCell(Text(
                                                    element.amount.toString(),
                                                    style: TextStyle(
                                                      fontSize: 16.0.sp,
                                                      color: kColorWhite,
                                                    ))),
                                                DataCell(Text(
                                                    element.amountCurrentBalance
                                                        .toString(),
                                                    style: TextStyle(
                                                      fontSize: 16.0.sp,
                                                      color: kColorWhite,
                                                    ))),
                                                DataCell(Text(
                                                    element.amountCashierPaid
                                                        .toString(),
                                                    style: TextStyle(
                                                      fontSize: 16.0.sp,
                                                      color: kColorWhite,
                                                    ))),
                                                DataCell(Text(
                                                    element.area.toString(),
                                                    style: TextStyle(
                                                      fontSize: 16.0.sp,
                                                      color: kColorWhite,
                                                    ))),
                                              ],
                                            )),
                                      )
                                      .toList(),
                              //[
                              /*
                                  DataRow(cells: [
                                    DataCell(Text("Id: ",
                                        style: TextStyle(
                                          fontSize: 16.0.sp,
                                          color: kColorWhite,
                                        ))),
                                    DataCell(
                                        Text(getTicketInfoResult.ticketId ?? "",
                                            style: TextStyle(
                                              fontSize: 12.0.sp,
                                              color: kColorWhite,
                                            ))),
                                  ]),
                                  DataRow(cells: [
                                    DataCell(Text("Estatus: ",
                                        style: TextStyle(
                                          fontSize: 16.0.sp,
                                          color: kColorWhite,
                                        ))),
                                    DataCell(Text(
                                        getTicketInfoResult.ticketStatus ?? "",
                                        style: TextStyle(
                                          fontSize: 16.0.sp,
                                          color: kColorWhite,
                                        ))),
                                  ]),
                                   */
                              //]
                            ),
                          ),
                          ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: kColorBTNAzulB,
                                foregroundColor: kColorBTNAzulL,
                              ),
                              onPressed: _successConsultaTicket
                                  ? () {
                                      _goto_ImprimirUltimos10(
                                          context, getTicketInfoResult);
                                    }
                                  : null,
                              child: Text('IMPRIMIR COMPROBANTE',
                                  style: TextStyle(fontSize: 16.0.sp))),
                          /*
                          IconButton(
                            icon: const Icon(Icons.check_circle),
                            iconSize: 50,
                            color: kColorGreenAlerta,
                            onPressed: () {},
                          ),
                          Text(
                            "CODIGO CORRECTO",
                            style: TextStyle(
                                fontSize: 16.0.sp, color: kColorGreenAlerta),
                            textAlign: TextAlign.center,
                          ),
                           */
                          //Text(_errorMessage)
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      persistentFooterButtons: const [Footer(true)],
    );
  }

  _consultarTickets() async {
    String? pass = await Util.storage.read(key: "token");
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String telefono = prefs.getString('telefono')!;

    GetLastTop10TicketCreatesService getTicketService =
        GetLastTop10TicketCreatesService();
    Response? response =
        await getTicketService.getLastTop10TicketCreates(telefono, pass!);
    if (response != null) {
      if (response.statusCode == 200) {
        //print(response.body);
        var xmlResponse = XmlDocument.parse(response.body);

        var xml2Json = Xml2Json();
        xml2Json.parse(xmlResponse.toString());

        var jsonResponse = xml2Json.toParker();
        //print("jsonResponse: -----------------------------------");
        //print(jsonResponse);

        var data = jsonDecode(jsonResponse);
        if (kDebugMode) {
          print("data: -------------------------------------------");
          print(data);

          print("data2: -------------------------------------------");
          print(data["soap:Envelope"]["soap:Body"]
                  ["GetLastTop10TicketCreatesResponse"]
              ["GetLastTop10TicketCreatesResult"]);
        }

        setState(() {
          getTicketInfoResult = GetLastTop10TicketCreatesResult.fromJson(
              data["soap:Envelope"]["soap:Body"]
                      ["GetLastTop10TicketCreatesResponse"]
                  ["GetLastTop10TicketCreatesResult"]);

          /*
          if (getTicketInfoResult.schema!.element!.complexType!.choice!.element!.complexType!.sequence!.element! != null){
            listaEncabezados = getTicketInfoResult.schema!.element!.complexType!.choice!.element!.complexType!.sequence!.element!;
          }
           */

          listaTabla = getTicketInfoResult.diffgram!.newDataSet!.table!;
          _successConsultaTicket = true;
        });
      }
    }
  }

  void _goto_ImprimirUltimos10(BuildContext context,
      GetLastTop10TicketCreatesResult lastTop10TicketResult) {
    Navigator.of(context)
        .pushNamed('/imprimirUltimos10', arguments: lastTop10TicketResult);
  }
}
