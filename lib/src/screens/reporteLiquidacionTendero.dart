// ignore_for_file: non_constant_identifier_names, file_names

import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:intl/intl.dart';
import 'package:promos/src/screens/pdf/pdfpreviewLiquidacionTendero.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';
import 'package:xml/xml.dart';
import 'package:xml2json/xml2json.dart';

import '../components/responsesSOAP/report_liquidacion_tendero_response.dart';
import '../components/services/report_service.dart';
import '../components/util.dart';
import '../constants.dart';
import 'footer.dart';

class ReporteLiquidacionTendero extends StatefulWidget {
  const ReporteLiquidacionTendero({
    Key? key,
  }) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return ReporteLiquidacionTenderoState();
  }
}

class ReporteLiquidacionTenderoState extends State<ReporteLiquidacionTendero> {
  TextEditingController dateInput = TextEditingController();

  late ReportLiquidacionTenderoResult reportLiquidacionTenderoResultResult =
      ReportLiquidacionTenderoResult();
  final ScrollController _controller = ScrollController();
  late TableL primeraTabla = TableL();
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
        title: const Text('LIQUIDACION DIARIA'),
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
                                                    PdfPreviewPageLiquidacionTendero(
                                                        primeraTabla:
                                                            primeraTabla,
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
                                    dataRowColor:
                                        MaterialStateColor.resolveWith(
                                            (states) => Colors.white30),
                                    headingRowHeight: 0,
                                    headingRowColor:
                                        MaterialStateColor.resolveWith(
                                            (states) => Colors.blue),
                                    columns: const [
                                      DataColumn(label: Text("")),
                                      DataColumn(label: Text("")),
                                    ],
                                    rows: [
                                      DataRow(cells: <DataCell>[
                                        DataCell(Text(
                                            primeraTabla.gmSerialNumber
                                                .toString(),
                                            style: const TextStyle(
                                              color: kColorWhite,
                                            ))),
                                        const DataCell(Text("")),
                                      ]),
                                      DataRow(cells: <DataCell>[
                                        const DataCell(Text("Inc Ti",
                                            style: TextStyle(
                                              color: kColorWhite,
                                            ))),
                                        DataCell(
                                            Text(primeraTabla.incTi.toString(),
                                                style: const TextStyle(
                                                  color: kColorWhite,
                                                ))),
                                      ]),
                                      DataRow(cells: <DataCell>[
                                        const DataCell(Text("Inc To",
                                            style: TextStyle(
                                              color: kColorWhite,
                                            ))),
                                        DataCell(
                                            Text(primeraTabla.incTo.toString(),
                                                style: const TextStyle(
                                                  color: kColorWhite,
                                                ))),
                                      ]),
                                      DataRow(cells: <DataCell>[
                                        const DataCell(
                                            Text("Medidor de Ganancias",
                                                style: TextStyle(
                                                  color: kColorWhite,
                                                ))),
                                        DataCell(Text(
                                            primeraTabla.winMeter.toString(),
                                            style: const TextStyle(
                                              color: kColorWhite,
                                            ))),
                                      ]),
                                      DataRow(cells: <DataCell>[
                                        const DataCell(Text("ProgWAP",
                                            style: TextStyle(
                                              color: kColorWhite,
                                            ))),
                                        DataCell(Text(
                                            primeraTabla.progWap.toString(),
                                            style: const TextStyle(
                                              color: kColorWhite,
                                            ))),
                                      ]),
                                      DataRow(cells: <DataCell>[
                                        const DataCell(Text("colJuegosPart",
                                            style: TextStyle(
                                              color: kColorWhite,
                                            ))),
                                        DataCell(Text(
                                            primeraTabla.colJuegosPart
                                                .toString(),
                                            style: const TextStyle(
                                              color: kColorWhite,
                                            ))),
                                      ]),
                                      DataRow(cells: <DataCell>[
                                        const DataCell(Text("IVA",
                                            style: TextStyle(
                                              color: kColorWhite,
                                            ))),
                                        DataCell(
                                            Text(primeraTabla.iva.toString(),
                                                style: const TextStyle(
                                                  color: kColorWhite,
                                                ))),
                                      ]),
                                      DataRow(cells: <DataCell>[
                                        const DataCell(Text("Conexion",
                                            style: TextStyle(
                                              color: kColorWhite,
                                            ))),
                                        DataCell(Text(
                                            primeraTabla.connection.toString(),
                                            style: const TextStyle(
                                              color: kColorWhite,
                                            ))),
                                      ]),
                                      DataRow(cells: <DataCell>[
                                        const DataCell(
                                            Text("Total Utilidad Operativa",
                                                style: TextStyle(
                                                  color: kColorWhite,
                                                ))),
                                        DataCell(Text(
                                            primeraTabla.totalUtilidadOperativa
                                                .toString(),
                                            style: const TextStyle(
                                              color: kColorWhite,
                                            ))),
                                      ]),
                                      DataRow(cells: <DataCell>[
                                        const DataCell(
                                            Text("Total del Establecimiento",
                                                style: TextStyle(
                                                  color: kColorWhite,
                                                ))),
                                        DataCell(Text(
                                            primeraTabla.totalEstablishmentPart
                                                .toString(),
                                            style: const TextStyle(
                                              color: kColorWhite,
                                            ))),
                                      ]),
                                      DataRow(cells: <DataCell>[
                                        const DataCell(
                                            Text("Porcentaje Establecimiento",
                                                style: TextStyle(
                                                  color: kColorWhite,
                                                ))),
                                        DataCell(Text(
                                            primeraTabla.percentageEstablishment
                                                .toString(),
                                            style: const TextStyle(
                                              color: kColorWhite,
                                            ))),
                                      ]),
                                      DataRow(cells: <DataCell>[
                                        const DataCell(Text("Vendidos",
                                            style: TextStyle(
                                              color: kColorWhite,
                                            ))),
                                        DataCell(Text(
                                            primeraTabla.tktInTdv.toString(),
                                            style: const TextStyle(
                                              color: kColorWhite,
                                            ))),
                                      ]),
                                      DataRow(cells: <DataCell>[
                                        const DataCell(Text("Pagados",
                                            style: TextStyle(
                                              color: kColorWhite,
                                            ))),
                                        DataCell(Text(
                                            primeraTabla.tktOutTdv.toString(),
                                            style: const TextStyle(
                                              color: kColorWhite,
                                            ))),
                                      ]),
                                      DataRow(cells: <DataCell>[
                                        const DataCell(Text("Flotante",
                                            style: TextStyle(
                                              color: kColorWhite,
                                            ))),
                                        DataCell(Text(
                                            primeraTabla.tktFlotante.toString(),
                                            style: const TextStyle(
                                              color: kColorWhite,
                                            ))),
                                      ]),
                                      DataRow(cells: <DataCell>[
                                        const DataCell(Text("Diferencia",
                                            style: TextStyle(
                                              color: kColorWhite,
                                            ))),
                                        DataCell(Text(
                                            primeraTabla.winTktTdv.toString(),
                                            style: const TextStyle(
                                              color: kColorWhite,
                                            ))),
                                      ]),
                                      DataRow(cells: <DataCell>[
                                        const DataCell(Text("Parte Devengada",
                                            style: TextStyle(
                                              color: kColorWhite,
                                            ))),
                                        DataCell(Text(
                                            primeraTabla
                                                .establishmentPartAccrued
                                                .toString(),
                                            style: const TextStyle(
                                              color: kColorWhite,
                                            ))),
                                      ]),
                                      DataRow(cells: <DataCell>[
                                        const DataCell(Text("Consignacion",
                                            style: TextStyle(
                                              color: kColorWhite,
                                            ))),
                                        DataCell(Text(
                                            primeraTabla.collectionOrConsignment
                                                .toString(),
                                            style: const TextStyle(
                                              color: kColorWhite,
                                            ))),
                                      ]),
                                    ]),
                              ),
                              Container(height: 10),
                              SingleChildScrollView(
                                physics: const BouncingScrollPhysics(),
                                scrollDirection: Axis.horizontal,
                                child: DataTable(
                                  dataRowColor: MaterialStateColor.resolveWith(
                                      (states) => Colors.white30),
                                  headingRowColor:
                                      MaterialStateColor.resolveWith(
                                          (states) => Colors.white24),
                                  sortColumnIndex: 3,
                                  columns: const [
                                    DataColumn(
                                        label: Text("Numero Serie",
                                            style: TextStyle(
                                              color: kColorWhite,
                                            ))),
                                    DataColumn(
                                        label: Text("Establecimiento",
                                            style: TextStyle(
                                              color: kColorWhite,
                                            ))),
                                    DataColumn(
                                        label: Text("Inc Ti",
                                            style: TextStyle(
                                              color: kColorWhite,
                                            ))),
                                    DataColumn(
                                        label: Text("Inc To",
                                            style: TextStyle(
                                              color: kColorWhite,
                                            ))),
                                    DataColumn(
                                        label: Text("Medidor de Ganancias",
                                            style: TextStyle(
                                              color: kColorWhite,
                                            ))),
                                    DataColumn(
                                        label: Text("ProgWAP",
                                            style: TextStyle(
                                              color: kColorWhite,
                                            ))),
                                    DataColumn(
                                        label: Text("colJuegosPart",
                                            style: TextStyle(
                                              color: kColorWhite,
                                            ))),
                                    DataColumn(
                                        label: Text("IVA",
                                            style: TextStyle(
                                              color: kColorWhite,
                                            ))),
                                    DataColumn(
                                        label: Text("Conexion",
                                            style: TextStyle(
                                              color: kColorWhite,
                                            ))),
                                    DataColumn(
                                        label: Text("Total Utilidad Operativa",
                                            style: TextStyle(
                                              color: kColorWhite,
                                            ))),
                                    DataColumn(
                                        label: Text("Total del Establecimiento",
                                            style: TextStyle(
                                              color: kColorWhite,
                                            ))),
                                  ],
                                  rows:
                                      listaTabla // Loops through dataColumnText, each iteration assigning the value to element
                                          .map(
                                            ((element) => DataRow(
                                                  cells: <DataCell>[
                                                    DataCell(Text(
                                                        element.gmSerialNumber,
                                                        style: const TextStyle(
                                                          color: kColorWhite,
                                                        ))),
                                                    DataCell(Text(
                                                        element.establishment
                                                            .toString(),
                                                        style: const TextStyle(
                                                          color: kColorWhite,
                                                        ))),
                                                    DataCell(Text(
                                                        element.incTi
                                                            .toString(),
                                                        style: const TextStyle(
                                                          color: kColorWhite,
                                                        ))),
                                                    DataCell(Text(
                                                        element.incTo
                                                            .toString(),
                                                        style: const TextStyle(
                                                          color: kColorWhite,
                                                        ))),
                                                    DataCell(Text(
                                                        element.winMeter
                                                            .toString(),
                                                        style: const TextStyle(
                                                          color: kColorWhite,
                                                        ))),
                                                    DataCell(Text(
                                                        element.progWap
                                                            .toString(),
                                                        style: const TextStyle(
                                                          color: kColorWhite,
                                                        ))),
                                                    DataCell(Text(
                                                        element.colJuegosPart
                                                            .toString(),
                                                        style: const TextStyle(
                                                          color: kColorWhite,
                                                        ))),
                                                    DataCell(Text(
                                                        element.iva.toString(),
                                                        style: const TextStyle(
                                                          color: kColorWhite,
                                                        ))),
                                                    DataCell(Text(
                                                        element.connection
                                                            .toString(),
                                                        style: const TextStyle(
                                                          color: kColorWhite,
                                                        ))),
                                                    DataCell(Text(
                                                        element
                                                            .totalUtilidadOperativa
                                                            .toString(),
                                                        style: const TextStyle(
                                                          color: kColorWhite,
                                                        ))),
                                                    DataCell(Text(
                                                        element
                                                            .totalEstablishmentPart
                                                            .toString(),
                                                        style: const TextStyle(
                                                          color: kColorWhite,
                                                        ))),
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
    Response? response = await reportService.reportLiquidacionTenderoService(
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
              ["Report_LiquidacionTenderoResponse"]);
        }

        setState(() {
          reportLiquidacionTenderoResultResult =
              ReportLiquidacionTenderoResult.fromJson(data["soap:Envelope"]
                      ["soap:Body"]["Report_LiquidacionTenderoResponse"]
                  ["Report_LiquidacionTenderoResult"]);

          primeraTabla = reportLiquidacionTenderoResultResult
              .diffgram!.newDataSet!.table![0];
          reportLiquidacionTenderoResultResult.diffgram!.newDataSet!.table!
              .removeAt(0);
          listaTabla =
              reportLiquidacionTenderoResultResult.diffgram!.newDataSet!.table!;
        });
      }
    }
  }
}
