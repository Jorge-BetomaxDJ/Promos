// ignore_for_file: non_constant_identifier_names

import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:promos/src/components/services/ticket_service.dart';
import 'package:promos/src/components/util.dart';
import 'package:promos/src/constants.dart';
import 'package:promos/src/screens/models/appBarModel.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';
import 'package:xml/xml.dart';
import 'package:xml2json/xml2json.dart';

import '../components/responsesSOAP/ticket_result.dart';
//import '../components/util.dart';
import 'footer.dart';

class NuevoTicket extends StatefulWidget {
  const NuevoTicket({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _NuevoTicket createState() => _NuevoTicket();
}

class _NuevoTicket extends State<NuevoTicket> {
  late TextEditingController searchController;
  late bool _isSuccess = false;
  late bool _isError = false;
  late CreateNewTicketResult createNewTicketResult = CreateNewTicketResult();

  //String _errorMessage = "";
  String selectedValue = "2000";
  String? infoUser = "";


  void showToast() {
    setState(() {
      _isError = !_isError;
    });
  }

  @override
  void initState() {
    _initUser();
    searchController = TextEditingController();
    super.initState();
    if (kDebugMode) {
      print("Iniciado");
    }
  }

  _initUser() async {
    infoUser = await Util.storage.read(key: "infoUser");
    if (kDebugMode) {
      print(infoUser);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Scaffold(
          backgroundColor: kColorBody,
          appBar: AppBarModel(title: "NUEVO TICKET"),
          body: SingleChildScrollView(
              child: Column(children: [
            Center(
                child: Container(
              width: 80.0.w,
              //height: 80.0.h,
              padding: EdgeInsets.only(top: 1.0.h),
              alignment: Alignment.topCenter,
              child: _getBody(context),
            )),
          ])),
          persistentFooterButtons: const [Footer(true)],
        )
      ],
    );
  }

  Widget _getBody(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(
          "Monto",
          style: TextStyle(
              fontSize: 18.0.sp,
              color: kColorWhite,
              fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        DropdownButton(
          items: dropdownItems,
          value: selectedValue,
          isExpanded: true,
          alignment: Alignment.center,
          onChanged: (String? newValue) {
            setState(() {
              selectedValue = newValue!;
            });
          },
          style: TextStyle(fontSize: 16.0.sp, color: kColorWhite),
          dropdownColor: kColorDarkGray,
        ),
        //TextButton(onPressed: onPressed, child: child)
        ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: kColorBTNAzulB,
              foregroundColor: kColorBTNAzulL,
            ),
            onPressed: () => _displayDialog(context),
            child: Text("Crear ticket", style: TextStyle(fontSize: 16.0.sp))),

        Visibility(
          visible: _isError,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              IconButton(
                icon: const Icon(Icons.cancel),
                iconSize: 50,
                color: Colors.red,
                onPressed: () {},
              ),
              Text("ERROR NO SE PUDO CREAR EL TICKET",
                  style: TextStyle(fontSize: 16.0.sp, color: kColorRojoAlerta),
                  textAlign: TextAlign.center),
              //Text(_errorMessage)
            ],
          ),
        ),
        Visibility(
          visible: _isSuccess,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              IconButton(
                icon: const Icon(Icons.check_circle),
                iconSize: 50,
                color: kColorGreenAlerta,
                onPressed: () {},
              ),
              Text("TICKET CREADO CORRECTAMENTE",
                  style: TextStyle(fontSize: 16.0.sp, color: kColorGreenAlerta),
                  textAlign: TextAlign.center),
              DataTable(
                  sortAscending: false,
                  headingRowHeight: 0,
                  dataRowHeight: 30,
                  columns: const [
                    DataColumn(label: Text("")),
                    DataColumn(label: Text(''))
                  ],
                  rows: [
                    DataRow(cells: [
                      DataCell(Text("Id: ",
                          style: TextStyle(
                            fontSize: 16.0.sp,
                            color: kColorWhite,
                          ))),
                      DataCell(
                          Text(createNewTicketResult.ticketId ?? "",
                              style: TextStyle(
                                fontSize: 12.0.sp,
                                color: kColorWhite,
                              ))),
                    ]),
                    DataRow(cells: [
                      DataCell(Text("Numero: ",
                          style: TextStyle(
                            fontSize: 16.0.sp,
                            color: kColorWhite,
                          ))),
                      DataCell(Text(
                          createNewTicketResult.ticketNumber
                              .toString(),
                          style: TextStyle(
                            fontSize: 16.0.sp,
                            color: kColorWhite,
                          ))),
                    ]),
                    DataRow(
                        cells: [
                          DataCell(
                              Text("Fecha creacion: ",
                                  style: TextStyle(
                                    fontSize: 12.0.sp,
                                    color: kColorWhite,
                                  ))),
                          DataCell(Text(
                              createNewTicketResult.dateTimeCreate != null ? createNewTicketResult.dateTimeCreate!.toString() : "",
                              style: TextStyle(
                                fontSize: 12.0.sp,
                                color: kColorWhite,
                              ))),
                        ]),
                    DataRow(cells: [
                      DataCell(Text("Local: ",
                          style: TextStyle(
                            fontSize: 16.0.sp,
                            color: kColorWhite,
                          ))),
                      DataCell(Text(
                          createNewTicketResult.local?? "",
                          style: TextStyle(
                            fontSize: 16.0.sp,
                            color: kColorWhite,
                          ))),
                    ]),
                    DataRow(cells: [
                      DataCell(Text("Folio Serie: ",
                          style: TextStyle(
                            fontSize: 12.0.sp,
                            color: kColorWhite,
                          ))),
                      DataCell(Text(
                          createNewTicketResult.folioSerie?? "",
                          style: TextStyle(
                            fontSize: 16.0.sp,
                            color: kColorWhite,
                          ))),
                    ]),
                    DataRow(cells: [
                      DataCell(Text("Folio Numero: ",
                          style: TextStyle(
                            fontSize: 12.0.sp,
                            color: kColorWhite,
                          ))),
                      DataCell(Text(
                          createNewTicketResult.folioNumber?? "",
                          style: TextStyle(
                            fontSize: 16.0.sp,
                            color: kColorWhite,
                          ))),
                    ]),
                    DataRow(cells: [
                      DataCell(Text("Monto: ",
                          style: TextStyle(
                            fontSize: 12.0.sp,
                            color: kColorWhite,
                          ))),
                      DataCell(Text(
                          createNewTicketResult.ticketAmount != null ? createNewTicketResult.ticketAmount.toString() : "",
                          style: TextStyle(
                            fontSize: 16.0.sp,
                            color: kColorWhite,
                          ))),
                    ]),
                  ]
              ),
            ],
          ),
        ),
        ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: kColorBTNAzulB,
              foregroundColor: kColorBTNAzulL,
            ),
            onPressed: _isSuccess
                ? () {
                    if (kDebugMode) {
                      print('Submit');
                    }
                    _goto_ImprimirTicket(context, createNewTicketResult);
                  }
                : null,
            child:
                Text('Imprimir Ticket', style: TextStyle(fontSize: 16.0.sp))),
      ],
    );
  }

  List<DropdownMenuItem<String>> get dropdownItems {
    List<DropdownMenuItem<String>> menuItems = [
      const DropdownMenuItem(value: "2000", child: Text("2000")),
      const DropdownMenuItem(value: "5000", child: Text("5000")),
      const DropdownMenuItem(value: "10000", child: Text("10000")),
      const DropdownMenuItem(value: "20000", child: Text("20000")),
      const DropdownMenuItem(value: "50000", child: Text("50000")),
      const DropdownMenuItem(value: "100000", child: Text("100000")),
    ];
    return menuItems;
  }

  Future<void> _crearTicket() async {
    String? sessionn = await Util.storage.read(key: "sessionId");
    String? pass = await Util.storage.read(key: "token");
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String telefono = prefs.getString('telefono')!;

    if (kDebugMode) {
      print(infoUser);
      //print(sessionn);
      //print(pass);
      //print(telefono);
    }


    TicketService ticketService = TicketService();
    Response? response = await ticketService.crearTicket(
        telefono, pass!, sessionn!, selectedValue);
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
        //print("data: -------------------------------------------");
        //print(data);
        createNewTicketResult = CreateNewTicketResult.fromJson(
            data["soap:Envelope"]["soap:Body"]["CreateNewTicketResponse"]
                ["CreateNewTicketResult"]);
        if (createNewTicketResult.errorCode == 0) {
          if (kDebugMode) {
            print("Folio ticket:");
            print(createNewTicketResult.folioNumber);
          }

          setState(() {
            _isSuccess = !_isSuccess;
          });
        } else {
          if (kDebugMode) {
            print("no se pudo crear ticket");
            print(createNewTicketResult.errorMessage);
          }

          setState(() {
            //_errorMessage = createNewTicketResult.errorMessage!;
            _isError = !_isError;
          });
        }
      }
    }
  }

  void _goto_ImprimirTicket(
      BuildContext context, CreateNewTicketResult createNewTicketResult) {
    Navigator.of(context)
        .pushNamed('/imprimirTicket', arguments: createNewTicketResult);
  }

  _displayDialog(BuildContext context) async {
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text('AVISO'),
            content: Text("ESTA A PUNTO DE CREAR UN TIKET POR LA CANTIDAD DE: $selectedValue"),
            actions: <Widget>[
              TextButton(
                child: const Text('CREAR TICKET'),
                onPressed: () {
                  Navigator.of(context).pop();
                  FocusScope.of(context).requestFocus(FocusNode());
                  _crearTicket();
                },
              ),
              TextButton(
                child: const Text('CANCELAR'),
                onPressed: () {
                  Navigator.of(context).pop();
                  FocusScope.of(context).requestFocus(FocusNode());
                },
              )
            ],
          );
        });
  }
}
