// ignore_for_file: non_constant_identifier_names

import 'dart:convert';

import 'package:barcode_scan2/barcode_scan2.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';
import 'package:xml/xml.dart';
import 'package:xml2json/xml2json.dart';

import '../components/responsesSOAP/GetTicketInfoResult.dart';
import '../components/responsesSOAP/ticket_result.dart';
import '../components/services/get_ticket_info_service.dart';
import '../components/services/pay_ticket_service.dart';
import '../components/util.dart';
import '../constants.dart';
import 'footer.dart';

class PagarTiket extends StatefulWidget {
  const PagarTiket({
    Key? key,
  }) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return PagarTiketState();
  }
}

class PagarTiketState extends State<PagarTiket> {
  //String _barcode = "";
  final folioTEC = TextEditingController();
  //late FocusNode folioFocus = new FocusNode();
  late bool _resultadoQR = true;
  String errorQR = "";
  final _formKey = GlobalKey<FormState>();

  late bool _successConsultaTicket = false;
  late bool _errorConsultaTicket = false;
  String _errorMessageConsultaTicket = "";
  late GetTicketInfoResult getTicketInfoResult = GetTicketInfoResult();
  late CreateNewTicketResult createNewTicketResult;
  late bool _successPagarTicket = false;
  late bool _errorPagarTicket = false;
  String _errorMessagePagarTicket = "";
  final _textFieldController = TextEditingController();
  final ScrollController _controller = ScrollController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kColorBody,
      appBar: AppBar(
        title: const Text('PAGAR TICKET'),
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
                    Form(
                      key: _formKey,
                      child: TextFormField(
                          controller: folioTEC,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Ingrese un folio';
                            }
                            return null;
                          },
                          //focusNode: this.folioFocus,
                          style: TextStyle(
                              fontSize: 16.0.sp, color: kColorDarkGray),
                          decoration: InputDecoration(
                              counterText: "",
                              errorStyle: TextStyle(
                                fontSize: 16.0.sp,
                                color: kColorWrongField,
                              ),
                              errorBorder: const OutlineInputBorder(
                                  borderSide: BorderSide(
                                      color: kColorWrongField, width: 2.0)),
                              border: const OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: kColorWhite,
                                ),
                              ),
                              contentPadding: EdgeInsets.only(
                                  top: 1.30.h, bottom: 1.30.h, left: 4.44.w),
                              fillColor: kColorWhite,
                              filled: true,
                              suffixIcon: Padding(
                                padding: EdgeInsets.only(right: 3.3.w),
                                child: Icon(
                                  Icons.abc,
                                  color: kColorGreenButton,
                                  size: 6.0.w,
                                ),
                              ),
                              // enabledBorder: OutlineInputBorder(
                              //     borderSide:
                              //         BorderSide(color: Colors.grey[400], width: 2.0)),
                              hintText: "Numero de folio",
                              hintStyle: TextStyle(
                                  fontSize: 16.0.sp,
                                  color: kColorDarkGray,
                                  fontWeight: FontWeight.normal))),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kColorBTNAzulB,
                        foregroundColor: kColorBTNAzulL,
                      ),
                      onPressed: scan,
                      child: const Text('Scanear el código QR.'),
                    ),
                    Visibility(
                      visible: !_resultadoQR,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          IconButton(
                            icon: const Icon(Icons.cancel),
                            iconSize: 50,
                            color: Colors.red,
                            onPressed: () {},
                          ),
                          Text(
                            errorQR,
                            style: TextStyle(
                                fontSize: 16.0.sp, color: kColorWhite),
                            textAlign: TextAlign.center,
                          )
                        ],
                      ),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kColorBTNAzulB,
                        foregroundColor: kColorBTNAzulL,
                      ),
                      onPressed: () => _consultarTicket(context),
                      child: const Text('Consultar Ticket'),
                    ),
                    Visibility(
                      visible: _successConsultaTicket,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          DataTable(
                              sortAscending: false,
                              headingRowHeight: 0,
                              // ignore: deprecated_member_use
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
                                DataRow(cells: [
                                  DataCell(Text("Numero: ",
                                      style: TextStyle(
                                        fontSize: 16.0.sp,
                                        color: kColorWhite,
                                      ))),
                                  DataCell(Text(
                                      getTicketInfoResult.ticketNumber
                                          .toString(),
                                      style: TextStyle(
                                        fontSize: 16.0.sp,
                                        color: kColorWhite,
                                      ))),
                                ]),
                                DataRow(cells: [
                                  DataCell(Text("Fecha creacion: ",
                                      style: TextStyle(
                                        fontSize: 12.0.sp,
                                        color: kColorWhite,
                                      ))),
                                  DataCell(Text(
                                      getTicketInfoResult.dateTimeCreate != null
                                          ? getTicketInfoResult.dateTimeCreate!
                                              .toString()
                                          : "",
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
                                  DataCell(Text(getTicketInfoResult.local ?? "",
                                      style: TextStyle(
                                        fontSize: 16.0.sp,
                                        color: kColorWhite,
                                      ))),
                                ]),
                                DataRow(cells: [
                                  DataCell(Text("Nombre: ",
                                      style: TextStyle(
                                        fontSize: 16.0.sp,
                                        color: kColorWhite,
                                      ))),
                                  DataCell(
                                      Text(getTicketInfoResult.userName ?? "",
                                          style: TextStyle(
                                            fontSize: 14.0.sp,
                                            color: kColorWhite,
                                          ))),
                                ]),
                                DataRow(cells: [
                                  DataCell(Text("Folio Serie: ",
                                      style: TextStyle(
                                        fontSize: 12.0.sp,
                                        color: kColorWhite,
                                      ))),
                                  DataCell(
                                      Text(getTicketInfoResult.folioSerie ?? "",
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
                                      getTicketInfoResult.folioNumber ?? "",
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
                                      getTicketInfoResult.ticketAmount ?? "",
                                      style: TextStyle(
                                        fontSize: 16.0.sp,
                                        color: kColorWhite,
                                      ))),
                                ]),
                              ]),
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
                          //Text(_errorMessage)
                        ],
                      ),
                    ),
                    Visibility(
                      visible: _errorConsultaTicket,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          IconButton(
                            icon: const Icon(Icons.cancel),
                            iconSize: 50,
                            color: Colors.red,
                            onPressed: () {},
                          ),
                          Text(
                            _errorMessageConsultaTicket,
                            style: TextStyle(
                                fontSize: 16.0.sp, color: kColorRojoAlerta),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton(
                        onPressed: _successConsultaTicket
                            ? () => _displayDialog(context)
                            : null,
                        child: const Text('Pagar ticket')),
                    Visibility(
                      visible: _successPagarTicket,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          IconButton(
                            icon: const Icon(Icons.check_circle),
                            iconSize: 50,
                            color: kColorGreenAlerta,
                            onPressed: () {},
                          ),
                          Text(
                            "TICKET PAGADO",
                            style: TextStyle(
                                fontSize: 16.0.sp, color: kColorGreenAlerta),
                            textAlign: TextAlign.center,
                          ),
                          ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: kColorBTNAzulB,
                                foregroundColor: kColorBTNAzulL,
                              ),
                              onPressed: _successPagarTicket
                                  ? () {
                                      _goto_ImprimirTicket(
                                          context, createNewTicketResult);
                                    }
                                  : null,
                              child: Text('IMPRIMIR COMPROBANTE',
                                  style: TextStyle(fontSize: 16.0.sp))),
                        ],
                      ),
                    ),
                    Visibility(
                      visible: _errorPagarTicket,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          IconButton(
                            icon: const Icon(Icons.cancel),
                            iconSize: 50,
                            color: Colors.red,
                            onPressed: () {},
                          ),
                          Text(
                            _errorMessagePagarTicket,
                            style: TextStyle(
                                fontSize: 16.0.sp, color: kColorRojoAlerta),
                            textAlign: TextAlign.center,
                          ),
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

  Future scan() async {
    try {
      ScanResult barcode = await BarcodeScanner.scan();
      setState(() {
        _resultadoQR = true;
        folioTEC.text = barcode.rawContent;
      });
    } on PlatformException catch (e) {
      if (e.code == BarcodeScanner.cameraAccessDenied) {
        setState(() {
          _resultadoQR = false;
          errorQR = 'El usuario no dio permiso para el uso de la cámara!';
        });
      } else {
        _resultadoQR = false;
        setState(() => errorQR = 'Error desconocido $e');
      }
    } on FormatException {
      setState(() {
        _resultadoQR = false;
        errorQR =
            'nulo, el usuario presionó el botón de volver antes de escanear algo)';
      });
    } catch (e) {
      setState(() {
        _resultadoQR = false;
        errorQR = 'Error desconocido : $e';
      });
    }
  }

  _consultarTicket(BuildContext context) async {
    //print("Consultando ticket");
    if (_formKey.currentState!.validate()) {
      //print(folioTEC.text);

      GetTicketInfoService getTicketInfoService = GetTicketInfoService();
      Response? response =
          await getTicketInfoService.getTicketInfo(folioTEC.text);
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
          }

          getTicketInfoResult = GetTicketInfoResult.fromJson(
              data["soap:Envelope"]["soap:Body"]["GetTicketInfoResponse"]
                  ["GetTicketInfoResult"]);

          if (getTicketInfoResult.errorCode == 0) {
            //print("Folio ticket:");
            //print(getTicketInfoResult.folioNumber);
            setState(() {
              _successConsultaTicket = true;
              _errorConsultaTicket = false;
            });
          } else {
            //print("no se pudo encontrar el ticket");
            //print(getTicketInfoResult.errorMessage);
            setState(() {
              _errorMessageConsultaTicket = getTicketInfoResult.errorMessage!;
              _successConsultaTicket = false;
              _errorConsultaTicket = true;
            });
          }
        }
      }
    } else {
      setState(() {
        _successConsultaTicket = false;
        _errorConsultaTicket = false;
      });
    }
  }

  _pagarTicket(BuildContext context) async {
    //print("Pagar ticket");

    String? sessionn = await Util.storage.read(key: "sessionId");
    String? pass = await Util.storage.read(key: "token");
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String telefono = prefs.getString('telefono')!;

    //var validationCode = getTicketInfoResult.ticketId.substring(getTicketInfoResult.ticketId.length-4);
    //print(validationCode);

    PayTicketService payTicketService = PayTicketService();
    Response? response = await payTicketService.payTicket(
        telefono,
        pass!,
        sessionn!,
        getTicketInfoResult.ticketNumber!,
        _textFieldController.value.text,
        getTicketInfoResult.ticketId!);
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
        }

        setState(() {
          createNewTicketResult = CreateNewTicketResult.fromJson(
              data["soap:Envelope"]["soap:Body"]["PayTicketResponse"]
                  ["PayTicketResult"]);
        });

        if (createNewTicketResult.errorCode == 0) {
          //print("Folio ticket:");
          //print(createNewTicketResult.folioNumber);
          setState(() {
            _successPagarTicket = true;
            _errorPagarTicket = false;
            _scrollDown();
          });
        } else {
          if (kDebugMode) {
            print("no se pudo pagar el ticket");
            print(createNewTicketResult.errorMessage);
          }

          setState(() {
            _errorMessagePagarTicket = createNewTicketResult.errorMessage!;
            _successPagarTicket = false;
            _errorPagarTicket = true;
            _scrollDown();
          });
        }
        _textFieldController.text = "";
      }
    }
  }

  _displayDialog(BuildContext context) async {
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text('Ingrese codigo de seguridad'),
            content: TextField(
              controller: _textFieldController,
              decoration:
                  const InputDecoration(hintText: "Codigo de seguridad"),
            ),
            actions: <Widget>[
              TextButton(
                child: const Text('PAGAR'),
                onPressed: () {
                  Navigator.of(context).pop();
                  FocusScope.of(context).requestFocus(FocusNode());
                  _pagarTicket(context);
                  _scrollDown();
                },
              )
            ],
          );
        });
  }

  void _scrollDown() {
    _controller.animateTo(
      _controller.position.maxScrollExtent,
      duration: const Duration(seconds: 1),
      curve: Curves.fastOutSlowIn,
    );
  }

  void _goto_ImprimirTicket(
      BuildContext context, CreateNewTicketResult createNewTicketResult) {
    Navigator.of(context)
        .pushNamed('/imprimirTicketPagado', arguments: createNewTicketResult);
  }
}
