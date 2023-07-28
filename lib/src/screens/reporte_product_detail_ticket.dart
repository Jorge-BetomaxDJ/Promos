// ignore_for_file: non_constant_identifier_names, file_names

import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';
import 'package:xml/xml.dart';
import 'package:xml2json/xml2json.dart';

import '../components/responsesSOAP/report_product_detail_ticket_result.dart';
import '../components/services/report_service.dart';
import '../components/util.dart';
import '../constants.dart';
import 'footer.dart';
import 'pdf/pdfpreviewProductDetailTicket.dart';

class ReporteProductDetailTicket extends StatefulWidget {
  const ReporteProductDetailTicket({
    Key? key,
  }) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return ReporteProductDetailTicketState();
  }
}

class ReporteProductDetailTicketState
    extends State<ReporteProductDetailTicket> {
  TextEditingController dateInput = TextEditingController();

  late ReportProductDetailTicketResult getReportProductDetailTicketResult =
      ReportProductDetailTicketResult();
  final ScrollController _controller = ScrollController();
  late List<TableL> listaTabla = [];

  @override
  void initState() {
    String formattedDate = DateFormat('yyyy-MM-dd').format(DateTime.now());

    dateInput.text = formattedDate;

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kColorBody,
      appBar: AppBar(
        title: const Text('LIQUIDACION TENDERO'),
        backgroundColor: kColorHead,
      ),
      body: SingleChildScrollView(
        controller: _controller,
        child: Column(
          children: [
            Center(
              child: Container(
                width: 85.0.w,
                //height: 80.0.h,
                padding: EdgeInsets.only(top: 1.0.h),
                alignment: Alignment.topCenter,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Column(
                      //mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        TextField(
                          style: TextStyle(
                              fontSize: 15.0.sp,
                              color: kColorWhite,
                              decorationColor: kColorWhite,
                              fontWeight: FontWeight.bold),
                          controller: dateInput,
                          //editing controller of this TextField
                          decoration: const InputDecoration(
                            iconColor: kColorWhite,
                            icon:
                                Icon(Icons.calendar_today), //icon of text field
                            labelText: "Seleccione Fecha", //label text of field
                            labelStyle: TextStyle(
                              color: kColorWhite,
                            ),
                          ),
                          readOnly: true,
                          //set it true, so that user will not able to edit text
                          onTap: () async {
                            DateTime? pickedDate = await showDatePicker(
                                context: context,
                                initialDate: DateTime.now(),
                                firstDate: DateTime(1950),
                                //DateTime.now() - not to allow to choose before today.
                                lastDate: DateTime(2100));

                            if (pickedDate != null) {
                              if (kDebugMode) {
                                print(pickedDate);
                              } //pickedDate output format => 2021-03-10 00:00:00.000
                              String formattedDate =
                                  DateFormat('yyyy-MM-dd').format(pickedDate);
                              if (kDebugMode) {
                                print(formattedDate);
                              } //formatted date output using intl package =>  2021-03-16
                              setState(() {
                                dateInput.text =
                                    formattedDate; //set output date to TextField value.
                              });
                            } else {}
                          },
                        ),
                        ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: kColorBTNAzulB,
                              foregroundColor: kColorBTNAzulL,
                            ),
                            onPressed: _consultarServicio,
                            child: Text('CONSULTAR',
                                style: TextStyle(fontSize: 16.0.sp))),
                        Visibility(
                          visible: listaTabla.isNotEmpty,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: kColorBTNAzulB,
                                    foregroundColor: kColorBTNAzulL,
                                  ),
                                  //_nuevo ? () => _goto_Abrirturno(context) : null,
                                  onPressed: listaTabla.isEmpty
                                      ? null
                                      : () {
                                          Navigator.of(context).push(
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    PdfPreviewProductDetailTicket(
                                                        listaTablas:
                                                            listaTabla)),
                                          );
                                        },
                                  child: Text('PDF',
                                      style: TextStyle(fontSize: 16.0.sp))),
                              SingleChildScrollView(
                                physics: const BouncingScrollPhysics(),
                                scrollDirection: Axis.horizontal,
                                child: DataTable(
                                  dataRowColor: MaterialStateColor.resolveWith(
                                      (states) => Colors.white30),
                                  headingRowHeight: 0,
                                  headingRowColor:
                                      MaterialStateColor.resolveWith(
                                          (states) => Colors.blue),
                                  columns: const [
                                    DataColumn(label: Text("")),
                                    DataColumn(label: Text("")),
                                  ],
                                  rows:
                                      listaTabla // Loops through dataColumnText, each iteration assigning the value to element
                                          .map(
                                            ((element) => DataRow(
                                                  cells: <DataCell>[
                                                    DataCell(Text(
                                                        element.name.toString(),
                                                        style: const TextStyle(
                                                            color: kColorWhite,
                                                            fontSize: 11))),
                                                    DataCell(Text(
                                                        element.value
                                                            .toString(),
                                                        style: const TextStyle(
                                                            color: kColorWhite,
                                                            fontSize: 11))),
                                                  ],
                                                )),
                                          )
                                          .toList(),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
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

  _consultarServicio() async {
    String? pass = await Util.storage.read(key: "token");
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String telefono = prefs.getString('telefono')!;

    ReportService reportService = ReportService();
    Response? response = await reportService.reportProductDetailTicketService(
        telefono, pass!, dateInput.text);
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
              ["Report_ProductDetail_TicketResponse"]);
        }

        setState(() {
          getReportProductDetailTicketResult =
              ReportProductDetailTicketResult.fromJson(data["soap:Envelope"]
                      ["soap:Body"]["Report_ProductDetail_TicketResponse"]
                  ["Report_ProductDetail_TicketResult"]);

          //primeraTabla = reportLiquidacionTenderoResultResult.diffgram!.newDataSet!.table![0];
          //reportLiquidacionTenderoResultResult.diffgram!.newDataSet!.table!.removeAt(0);
          listaTabla =
              getReportProductDetailTicketResult.diffgram!.newDataSet!.table!;
        });
      }
    }
  }
}
