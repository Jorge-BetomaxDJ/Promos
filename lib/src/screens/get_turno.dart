// ignore_for_file: unused_field, library_private_types_in_public_api, prefer_typing_uninitialized_variables, use_build_context_synchronously

import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:promos/src/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';
import 'package:xml/xml.dart';
import 'package:xml2json/xml2json.dart';

import '../components/responsesSOAP/close_session_result.dart';
import '../components/responsesSOAP/get_session_info_result.dart';
import '../components/services/close_cashier_session_service.dart';
import '../components/services/get_cashier_session_info_service.dart';
import '../components/services/update_cashier_session_service.dart';
import '../components/util.dart';
import 'footer.dart';
import 'models/appBarModel.dart';

class GetTurno extends StatefulWidget {
  const GetTurno({
    Key? key,
  }) : super(key: key);

  @override
  _GetTurnoState createState() => _GetTurnoState();
}

class _GetTurnoState extends State<GetTurno> {
  late bool _sessionb;
  late bool _isUpdate = false;
  late String? _sessionId = "";
  late bool _isEmptySession = false;
  late FocusNode sessionFocus;
  final sessionTEC = TextEditingController();
  late bool _isSuccess = false;
  late bool _isError = false;
  late GetSessionInfoResult getSessionInfoResult;

  //final folioTEC = TextEditingController();
  final cantTicketTEC = TextEditingController();
  late String? _cantTicket = "";
  final fechaTEC = TextEditingController();
  late final String _fecha = "";
  final montoTEC = TextEditingController();
  late String? _monto = "";
  final folioTEC = TextEditingController();
  late String? _folio = "";
  final folioNumeroTEC = TextEditingController();
  late String? _folioNumero = "";

  var _errorMessage;

  @override
  void initState() {
    _sessionb = false;
    _sessionId = "";
    sessionFocus = FocusNode();
    super.initState();

    _consultarSesion();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Scaffold(
          backgroundColor: kColorBody,
          appBar: AppBarModel(
            title: "ADMNISTRAR TURNO",
          ),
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
        Text("Ingrese número de folio",
            style: TextStyle(
                fontSize: 18.0.sp,
                color: kColorWhite,
                fontWeight: FontWeight.bold)),
        TextFormField(
            controller: sessionTEC,
            enabled: !_sessionb,
            onSaved: (value) {
              _sessionId = value!;
              _isEmptySession = false;
            },
            // ignore: missing_return
            validator: (value) {
              if (value == null || value.isEmpty) {
                setState(() {
                  _isEmptySession = true;
                });
                return "Sesion Requerido";
              } else {
                setState(() {
                  _isEmptySession = false;
                });
              }
              return null;
            },
            focusNode: sessionFocus,
            style: TextStyle(fontSize: 16.0.sp, color: kColorDarkGray),
            decoration: InputDecoration(
                counterText: "",
                errorStyle: TextStyle(
                  fontSize: 16.0.sp,
                  color: kColorWrongField,
                ),
                errorBorder: const OutlineInputBorder(
                    borderSide:
                        BorderSide(color: kColorWrongField, width: 2.0)),
                border: const OutlineInputBorder(
                  borderSide: BorderSide(
                    color: kColorWhite,
                  ),
                ),
                contentPadding:
                    EdgeInsets.only(top: 1.30.h, bottom: 1.30.h, left: 4.44.w),
                fillColor: kColorWhite,
                filled: true,
                suffixIcon: Padding(
                  padding: EdgeInsets.only(right: 3.3.w),
                  child: Icon(
                    Icons.abc,
                    color:
                        _isEmptySession ? kColorWrongField : kColorGreenButton,
                    size: 6.0.w,
                  ),
                ),
                // enabledBorder: OutlineInputBorder(
                //     borderSide:
                //         BorderSide(color: Colors.grey[400], width: 2.0)),
                hintText: "session",
                hintStyle: TextStyle(
                    fontSize: 16.0.sp,
                    color: kColorDarkGray,
                    fontWeight: FontWeight.normal))),
        Visibility(
          visible: _isUpdate,
          child: Column(children: [
            Padding(padding: EdgeInsets.only(top: 1.0.h)),
            Text(
              "LA INFORMACION SE OBTUVO CORRECTAMENTE",
              style: TextStyle(fontSize: 18.sp, color: kColorGreenAlerta),
              textAlign: TextAlign.center,
            ),
            Padding(padding: EdgeInsets.only(top: 1.0.h)),
            Row(
              children: [
                Expanded(
                    child: Text(
                  'Fecha   ',
                  style: TextStyle(fontSize: 18.sp, color: kColorTextLabel),
                  textAlign: TextAlign.right,
                )),
                Padding(padding: EdgeInsets.only(right: 2.0.h)),
                Expanded(
                    child: TextFormField(
                        enabled: false,
                        controller: fechaTEC,
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: kColorWhite,
                            ),
                          ),
                          fillColor: kColorWhite,
                          filled: true,
                        )))
              ],
            ),
            Row(
              children: [
                Expanded(
                    child: Text(
                  'Cant. Ticket   ',
                  style: TextStyle(fontSize: 18.sp, color: kColorTextLabel),
                  textAlign: TextAlign.right,
                )),
                Padding(padding: EdgeInsets.only(right: 2.0.h)),
                Expanded(
                  child: TextFormField(
                      enabled: false,
                      keyboardType: TextInputType.number,
                      controller: cantTicketTEC,
                      onSaved: (value) {
                        _cantTicket = value!;
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Cantidad Ticket Requerido";
                        }
                        return null;
                      },
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: kColorWhite,
                          ),
                        ),
                        fillColor: kColorWhite,
                        filled: true,
                      )),
                )
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Monto   ',
                    style: TextStyle(fontSize: 18.sp, color: kColorTextLabel),
                    textAlign: TextAlign.right,
                  ),
                ),
                Padding(padding: EdgeInsets.only(right: 2.0.h)),
                Expanded(
                    child: TextFormField(
                        keyboardType: TextInputType.number,
                        controller: montoTEC,
                        onSaved: (value) {
                          _monto = value!;
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Monto Requerido";
                          }
                          return null;
                        },
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: kColorWhite,
                            ),
                          ),
                          fillColor: kColorWhite,
                          filled: true,
                        )))
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Folio   ',
                    style: TextStyle(fontSize: 18.sp, color: kColorTextLabel),
                    textAlign: TextAlign.right,
                  ),
                ),
                Padding(padding: EdgeInsets.only(right: 2.0.h)),
                Expanded(
                    child: TextFormField(
                        keyboardType: TextInputType.text,
                        controller: folioTEC,
                        onSaved: (value) {
                          _folio = value!;
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Folio Requerido";
                          }
                          return null;
                        },
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: kColorWhite,
                            ),
                          ),
                          fillColor: kColorWhite,
                          filled: true,
                        )))
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Folio Numero   ',
                    style: TextStyle(fontSize: 18.sp, color: kColorTextLabel),
                    textAlign: TextAlign.right,
                  ),
                ),
                Padding(padding: EdgeInsets.only(right: 2.0.h)),
                Expanded(
                    child: TextFormField(
                        keyboardType: TextInputType.number,
                        controller: folioNumeroTEC,
                        onSaved: (value) {
                          _folioNumero = value!;
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Folio Numero Requerido";
                          }
                          return null;
                        },
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: kColorWhite,
                            ),
                          ),
                          fillColor: kColorWhite,
                          filled: true,
                        )))
              ],
            ),
          ]),
        ),
        ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: kColorBTNAzulB,
              foregroundColor: kColorBTNAzulL,
            ),
            onPressed: () {
              if (_isUpdate) {
                _modificarSesion(context);
              } else {
                null;
              }
            },
            child: Text(
              'Modificar turno',
              style: TextStyle(fontSize: 16.0.sp),
            )),
        Visibility(
          visible: _isSuccess,
          child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: kColorBTNRojoB,
                  textStyle: const TextStyle(color: kColorWhite)),
              onPressed: () => _cerrar(),
              child: Text(
                'Cerrar turno',
                style: TextStyle(fontSize: 16.0.sp),
              )),
        ),
      ],
    );
  }

  Future<void> _consultarSesion() async {
    _sessionId = await Util.storage.read(key: "sessionId");
    String? pass = await Util.storage.read(key: "token");
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String userName = prefs.getString('telefono')!;

    sessionTEC.text = _sessionId!;
    if (kDebugMode) {
      print(_sessionId);
      print(pass);
      print(userName);
    }

    GetCashierSessionInfoService cashierSessionInfoService =
        GetCashierSessionInfoService();
    Response? response = await cashierSessionInfoService.GetCashierSessionInfo(
        userName, pass!, _sessionId!);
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

        getSessionInfoResult = GetSessionInfoResult.fromJson(
            data["soap:Envelope"]["soap:Body"]["GetCashierSessionInfoResponse"]
                ["GetCashierSessionInfoResult"]);
        await Util.storage.write(
            key: "sessionId",
            value: jsonEncode(getSessionInfoResult.sessionId));

        if (getSessionInfoResult.errorCode == 0) {
          if (kDebugMode) {
            print("Folio sesion:");
            print(getSessionInfoResult.folioSerie);
            print(getSessionInfoResult.sessionId);
          }

          setState(() {
            _isSuccess = !_isSuccess;
            _isUpdate = true;
            fechaTEC.text = getSessionInfoResult.dateTimeOpen.toString();
            cantTicketTEC.text =
                getSessionInfoResult.cantTicketCreated.toString();
            montoTEC.text =
                getSessionInfoResult.cashTheoreticalAmount.toString();
            folioTEC.text = getSessionInfoResult.folioSerie.toString();
            folioNumeroTEC.text =
                getSessionInfoResult.folioStartNumber.toString();
          });
        } else {
          if (kDebugMode) {
            print("no se pudo encontrar el folio");
            print(getSessionInfoResult.errorMessage);
          }

          setState(() {
            _errorMessage = getSessionInfoResult.errorMessage;
            _isError = !_isError;
            _isUpdate = false;
          });
        }
      }
    }
  }

  Future<void> _cerrar() async {
    String? sessionn = await Util.storage.read(key: "sessionId");
    String? pass = await Util.storage.read(key: "token");
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String userName = prefs.getString('telefono')!;

    if (kDebugMode) {
      print(sessionn);
      print(pass);
      print(userName);
    }

    CloseCashierSessionService cashierSessionService =
        CloseCashierSessionService();
    Response? response = await cashierSessionService.closeCashierSession(
        userName,
        pass!,
        sessionn!,
        getSessionInfoResult.cashTheoreticalAmount.toString(),
        getSessionInfoResult.creditCardAmount.toString(),
        getSessionInfoResult.handPayAmount.toString());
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

        CloseSessionResult closeSessionResult = CloseSessionResult.fromJson(
            data["soap:Envelope"]["soap:Body"]["CloseCashierSessionResponse"]
                ["CloseCashierSessionResult"]);

        /*
        mandar el _isSuccess y _isError a la pantalla de admin_turno para que muestre los mensajes
        de que se ce serro o no correctamente el turno
         */
        if (closeSessionResult.errorCode == 0) {
          //print("Turno cerrado:");
          //print(closeSessionResult.sessionId);
          await Util.storage.write(
              key: "sessionId",
              value: jsonEncode(closeSessionResult.sessionId));

          Navigator.of(context).pushNamed('/turnoResultado',
              arguments: {"succes": true, "action": "cerrar"});
        } else {
          //print("no se pudo cerrar el turno"); //
          //print(closeSessionResult.errorMessage);

          Navigator.of(context).pushNamed('/turnoResultado',
              arguments: {"succes": false, "action": "cerrar"});
        }
      }
    }
  }

  Future<void> _modificarSesion(BuildContext context) async {
    String? sessionn = await Util.storage.read(key: "sessionId");
    String? pass = await Util.storage.read(key: "token");
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String userName = prefs.getString('telefono')!;

    if (kDebugMode) {
      print(sessionn);
      print(pass);
      print(userName);
    }

    UpdateCashierSessionService cashierSessionService =
        UpdateCashierSessionService();
    Response? response = await cashierSessionService.updateCashierSession(
        userName,
        pass!,
        sessionn!,
        montoTEC.text,
        folioTEC.text,
        folioNumeroTEC.text);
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

        CloseSessionResult closeSessionResult = CloseSessionResult.fromJson(
            data["soap:Envelope"]["soap:Body"]["UpdateCashierSessionResponse"]
                ["UpdateCashierSessionResult"]);

        /*
        mandar el _isSuccess y _isError a la pantalla de admin_turno para que muestre los mensajes
        de que se ce serro o no correctamente el turno
         */
        if (closeSessionResult.errorCode == 0) {
          //print("Turno modificado:");
          //print(closeSessionResult.sessionId);
          Navigator.pop(context);
          _displayDialog(context, "Sesion modifcada correctamente");
        } else {
          //print("no se pudo modificar el turno el turno"); //
          //print(closeSessionResult.errorMessage);
          _displayDialog(context, "No se pudo modificar la sesion");
        }
      }
    }
  }

  _displayDialog(BuildContext context, String mensaje) async {
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text('Aviso'),
            content: Text(mensaje),
            actions: <Widget>[
              TextButton(
                child: const Text('OK'),
                onPressed: () {
                  Navigator.of(context).pop();
                  FocusScope.of(context).requestFocus(FocusNode());
                },
              )
            ],
          );
        });
  }

  void requestFocus(BuildContext context, FocusNode focusNode) {
    FocusScope.of(context).requestFocus(focusNode);
  }
}
