import 'dart:convert';

import 'package:barcode_scan2/barcode_scan2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';
import 'package:xml/xml.dart';
import 'package:xml2json/xml2json.dart';

import '../constants.dart';
import 'responsesSOAP/GetTicketInfoResult.dart';
import 'responsesSOAP/ticket_result.dart';
import 'services/get_ticket_info_service.dart';
import 'services/pay_ticket_service.dart';
import 'util.dart';

class QrScan extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return QrScanState();
  }
}

class QrScanState extends State<QrScan> {
  //String _barcode = "";
  final folioTEC = TextEditingController();
  //late FocusNode folioFocus = new FocusNode();
  late bool _resultadoQR = true;
  String errorQR = "";
  final _formKey = GlobalKey<FormState>();

  late bool _successConsultaTicket = false;
  late bool _errorConsultaTicket = false;
  String _errorMessageConsultaTicket = "";
  late GetTicketInfoResult getTicketInfoResult;
  late CreateNewTicketResult createNewTicketResult;
  late bool _successPagarTicket = false;
  late bool _errorPagarTicket = false;
  String _errorMessagePagarTicket = "";
  final _textFieldController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: kColorBody,
        appBar: AppBar(
          title: Text('PAGAR TICKET'),
          backgroundColor: kColorHead,
        ),
        body: SingleChildScrollView(
          child: Center(
            child: Container(
              width: 80.0.w,
              height: 80.0.h,
              padding: EdgeInsets.only(top: 1.0.h),
              alignment: Alignment.topCenter,
              child: Column(
                //mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Form(
                    key: _formKey,
                    child: TextFormField(
                        controller: folioTEC,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Ingrese un numero de ticket';
                          }
                          return null;
                        },
                        //focusNode: this.folioFocus,
                        style:
                            TextStyle(fontSize: 16.0.sp, color: kColorDarkGray),
                        decoration: InputDecoration(
                            counterText: "",
                            errorStyle: TextStyle(
                              fontSize: 16.0.sp,
                              color: kColorWrongField,
                            ),
                            errorBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                    color: kColorWrongField, width: 2.0)),
                            border: OutlineInputBorder(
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
                  SizedBox(
                    height: 20,
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kColorBTNAzulB,
                      foregroundColor: kColorBTNAzulL,
                    ),
                    onPressed: scan,
                    child: Text('Scanear el código QR.'),
                  ),
                  Visibility(
                    visible: !_resultadoQR,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        IconButton(
                          icon: const Icon(Icons.cancel), iconSize: 50,
                          color: Colors.red,
                          onPressed: () {},
                        ),
                        Text(errorQR, style: TextStyle(fontSize: 16.0.sp, color: kColorWhite),
                          textAlign: TextAlign.center,)
                      ],
                    ),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kColorBTNAzulB,
                      foregroundColor: kColorBTNAzulL,
                    ),
                    onPressed: () => _consultarTicket(context),
                    child: Text('Consultar Ticket'),
                  ),
                  Visibility(
                    visible: _successConsultaTicket,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        IconButton(
                          icon: const Icon(Icons.check_circle), iconSize: 50,
                          color: kColorGreenAlerta,
                          onPressed: () {},
                        ),
                        Text("CODIGO CORRECTO",
                            style: TextStyle(fontSize: 16.0.sp, color: kColorGreenAlerta),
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
                          icon: const Icon(Icons.cancel), iconSize: 50,
                          color: Colors.red,
                          onPressed: () {},
                        ),
                        Text(_errorMessageConsultaTicket, style: TextStyle(fontSize: 16.0.sp, color: kColorRojoAlerta),
                          textAlign: TextAlign.center,),
                      ],
                    ),
                  ),
                  ElevatedButton(
                      onPressed: _successConsultaTicket ? () => _displayDialog(context) : null ,
                      child: Text('Pagar ticket')
                  ),
                  Visibility(
                    visible: _successPagarTicket,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        IconButton(
                          icon: const Icon(Icons.check_circle), iconSize: 50,
                          color: kColorGreenAlerta,
                          onPressed: () {},
                        ),
                        Text("TICKET PAGADO", style: TextStyle(fontSize: 16.0.sp, color: kColorGreenAlerta),
                          textAlign: TextAlign.center,),
                        //Text(_errorMessage)
                      ],
                    ),
                  ),
                  Visibility(
                    visible: _errorPagarTicket,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        IconButton(
                          icon: const Icon(Icons.cancel), iconSize: 50,
                          color: Colors.red,
                          onPressed: () {},
                        ),
                        Text(_errorMessagePagarTicket, style: TextStyle(fontSize: 16.0.sp, color: kColorRojoAlerta),
                          textAlign: TextAlign.center,),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ));
  }

  Future scan() async {
    try {
      ScanResult barcode = await BarcodeScanner.scan();
      setState(() {
        this._resultadoQR = true;
        this.folioTEC.text = barcode.rawContent;
      });
    } on PlatformException catch (e) {
      if (e.code == BarcodeScanner.cameraAccessDenied) {
        setState(() {
          this._resultadoQR = false;
          this.errorQR = 'El usuario no dio permiso para el uso de la cámara!';
        });
      } else {
        this._resultadoQR = false;
        setState(() => this.errorQR = 'Error desconocido $e');
      }
    } on FormatException {
      setState(() {
        this._resultadoQR = false;
        this.errorQR =
            'nulo, el usuario presionó el botón de volver antes de escanear algo)';
      });
    } catch (e) {
      setState(() {
        this._resultadoQR = false;
        this.errorQR = 'Error desconocido : $e';
      });
    }
  }

  _consultarTicket(BuildContext context) async {
    print("Consultando ticket");
    if (_formKey.currentState!.validate()) {
      print(folioTEC.text);

      GetTicketInfoService getTicketInfoService = new GetTicketInfoService();
      Response? response =
          await getTicketInfoService.getTicketInfo(folioTEC.text);
      if (response != null) {
        if (response.statusCode == 200) {
          print(response.body);
          var xmlResponse = XmlDocument.parse(response.body);

          var xml2Json = Xml2Json();
          xml2Json.parse(xmlResponse.toString());

          var jsonResponse = xml2Json.toParker();
          print("jsonResponse: -----------------------------------");
          print(jsonResponse);

          var data = jsonDecode(jsonResponse);
          print("data: -------------------------------------------");
          print(data);
          getTicketInfoResult =
              GetTicketInfoResult.fromJson(data["soap:Envelope"]["soap:Body"]
                  ["GetTicketInfoResponse"]["GetTicketInfoResult"]);

          if (getTicketInfoResult.errorCode == 0) {
            print("Folio ticket:");
            print(getTicketInfoResult.folioNumber);
            setState(() {
              _successConsultaTicket = true;
              _errorConsultaTicket = false;
            });
          } else {
            print("no se pudo encontrar el ticket");
            print(getTicketInfoResult.errorMessage);
            setState(() {
              _errorMessageConsultaTicket = getTicketInfoResult.errorMessage!;
              _successConsultaTicket = false;
              _errorConsultaTicket = true;
            });
          }
        }
      }
    }else{
      setState(() {
        _successConsultaTicket = false;
        _errorConsultaTicket = false;
      });
    }
  }

  _pagarTicket(BuildContext context) async {
    print("Pagar ticket");

    String? sessionn = await Util.storage.read(key: "sessionId");
    String? pass = await Util.storage.read(key: "token");
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String telefono = prefs.getString('telefono')!;

    print(sessionn);
    print(pass);
    print(telefono);

    //var validationCode = getTicketInfoResult.ticketId.substring(getTicketInfoResult.ticketId.length-4);
    //print(validationCode);

    PayTicketService payTicketService = new PayTicketService();
    Response? response = await payTicketService.payTicket(
        telefono,
        pass!,
        sessionn!,
        getTicketInfoResult.ticketNumber!,
        _textFieldController.value.text,
        getTicketInfoResult.ticketId);
    if (response != null) {
      if (response.statusCode == 200) {
        print(response.body);
        var xmlResponse = XmlDocument.parse(response.body);

        var xml2Json = Xml2Json();
        xml2Json.parse(xmlResponse.toString());

        var jsonResponse = xml2Json.toParker();
        print("jsonResponse: -----------------------------------");
        print(jsonResponse);

        var data = jsonDecode(jsonResponse);
        print("data: -------------------------------------------");
        print(data);

        createNewTicketResult = CreateNewTicketResult
            .fromJson(data["soap:Envelope"]
        ["soap:Body"]["PayTicketResponse"]["PayTicketResult"]);
        if (createNewTicketResult.errorCode == 0) {
          print("Folio ticket:" );
          print(createNewTicketResult.folioNumber );
          setState(() {
            _successPagarTicket = true;
            _errorPagarTicket = false;
          });
        }else {
          print("no se pudo pagar el ticket");
          print(createNewTicketResult.errorMessage);
          setState(() {
            _errorMessagePagarTicket = createNewTicketResult.errorMessage!;
            _successPagarTicket = false;
            _errorPagarTicket = true;
          });
        }
        _textFieldController.text= "";
      }
    }
  }

  _displayDialog(BuildContext context) async {
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text('Ingrese codigo de seguridad'),
            content: TextField(
              controller: _textFieldController,
              decoration: InputDecoration(hintText: "Codigo de seguridad"),
            ),
            actions: <Widget>[
              new TextButton(
                child: new Text('PAGAR'),
                onPressed: () {
                  Navigator.of(context).pop();
                  FocusScope.of(context).requestFocus(new FocusNode());
                  _pagarTicket(context);
                },
              )
            ],
          );
        });
  }

}
