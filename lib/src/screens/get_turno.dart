import 'dart:convert';

import 'package:http/http.dart';
import 'package:promos/src/constants.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';
import 'package:xml/xml.dart';
import 'package:xml2json/xml2json.dart';

import '../components/responsesSOAP/close_session_result.dart';
import '../components/responsesSOAP/get_session_info_result.dart';
import '../components/services/close_cashier_session_service.dart';
import '../components/services/get_cashier_session_info_service.dart';
import '../components/util.dart';
import 'footer.dart';
import 'models/appBarModel.dart';


class GetTurno extends StatefulWidget {
  const GetTurno({super.key});
  @override
  _GetTurnoState createState() => _GetTurnoState();
}

class _GetTurnoState extends State<GetTurno> {
  late bool _sessionb;
  late bool _isUpdate = false;
  late String? _sessionId = "";
  late bool _isEmptySession=false;
  late FocusNode sessionFocus;
  final sessionTEC = TextEditingController();
  late  bool _isSuccess = false;
  late  bool _isError = false;
  late GetSessionInfoResult getSessionInfoResult;

  //final folioTEC = TextEditingController();
  final cantTicketTEC = TextEditingController();
  late String? _cantTicket = "";
  final fechaTEC = TextEditingController();
  late String? _fecha = "";
  final montoTEC = TextEditingController();
  late String? _monto = "";


  var _errorMessage;

  @override
  void initState() {
    _sessionb = false;
    _sessionId = "";
    sessionFocus = new FocusNode();
    super.initState();

    _consultarSesion();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Container(
          decoration: BoxDecoration(
              image: DecorationImage(
                  image: const AssetImage("assets/images/bitmap.png"),
                  colorFilter: ColorFilter.mode(
                      Colors.white.withOpacity(0.95), BlendMode.dstATop),
                  fit: BoxFit.cover)),
        ),
        Scaffold(
          backgroundColor: kColorBody,
          appBar: AppBarModel(
            title: "ADMNISTRAR TURNO",
            description: "ADMNISTRAR",
            iconAppBar: Icons.credit_card,
          ),
          body: Center(
            child: FractionallySizedBox(
              widthFactor: 1.00, // between 0 and 1
              heightFactor: 1.00,
              alignment: Alignment.topCenter,
              child: _getBody(context),
            ),
          ),
          persistentFooterButtons: [Footer(true)],
        )
      ],
    );
  }

  Widget _getBody(BuildContext context) {
    return SingleChildScrollView(
        child: Column(
          children: <Widget>[
            Container(
              //decoration: kColorBodyScreen,
              width: 80.0.w,
              height: 70.h,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                      "Ingrese número de folio",
                      style: TextStyle(
                          fontSize: 18.0.sp,
                          color: kColorWhite,
                          fontWeight: FontWeight.bold)),
                  Container(
                    child: TextFormField(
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
                      },
                      focusNode: this.sessionFocus,
                      style: TextStyle(fontSize: 14.0.sp, color: kColorDarkGray),
                      decoration: InputDecoration(
                          counterText: "",
                          errorStyle: TextStyle(
                            fontSize: 10.0.sp,
                            color: kColorWrongField,
                          ),
                          errorBorder: OutlineInputBorder(
                              borderSide:
                              BorderSide(color: kColorWrongField, width: 2.0)),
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
                              color: _isEmptySession
                                  ? kColorWrongField
                                  : kColorGreenButton,
                              size: 6.0.w,
                            ),
                          ),
                          // enabledBorder: OutlineInputBorder(
                          //     borderSide:
                          //         BorderSide(color: Colors.grey[400], width: 2.0)),
                          hintText: "session",
                          hintStyle: TextStyle(
                              fontSize: 14.0.sp,
                              color: kColorDarkGray,
                              fontWeight: FontWeight.normal))
                    ),
                    margin: EdgeInsets.only(
                      bottom: 1.30.h,
                      left: 8.0.w,
                      right: 8.0.w,
                    ),
                  ),
                  Visibility(
                    visible: _isUpdate,
                    child:
                      Column(
                        children:[
                          Text(
                            "LA INFORMACION SE OBTUVO CORRECTAMENTE",
                            style: TextStyle(fontSize: 14.0.sp, color: kColorGreenButton),
                            textAlign: TextAlign.center,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: Text('Cant. Ticket   ', textAlign: TextAlign.right, style: TextStyle(color: kColorTextLabel),)
                              ),
                              Expanded(
                                child: TextFormField(
                                  controller: cantTicketTEC,
                                  onSaved: (value) {
                                    _cantTicket = value!;
                                  },
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return "Cantidad Ticket Requerido";
                                    }
                                  },
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: kColorWhite,
                                      ),
                                    ),
                                    fillColor: kColorWhite,
                                    filled: true,
                                  )
                                ),
                              )
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: Text('Fecha   ', textAlign: TextAlign.right, style: TextStyle(color: kColorTextLabel),)
                              ),
                              Expanded(
                                child: TextFormField(
                                  enabled: false,
                                  controller: fechaTEC,
                                    decoration: InputDecoration(
                                      border: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: kColorWhite,
                                        ),
                                      ),
                                      fillColor: kColorWhite,
                                      filled: true,
                                    )
                                )
                              )
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: Text('Monto   ', textAlign: TextAlign.right, style: TextStyle(color: kColorTextLabel)),
                              ),
                              Expanded(
                                child: TextFormField(
                                  controller: montoTEC,
                                  onSaved: (value) {
                                    _monto = value!;
                                  },
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return "Monto Requerido";
                                    }
                                  },
                                    decoration: InputDecoration(
                                      border: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: kColorWhite,
                                        ),
                                      ),
                                      fillColor: kColorWhite,
                                      filled: true,
                                    )
                                )
                              )
                            ],
                          ),
                        ]
                      ),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kColorBTNAzulB,
                      foregroundColor: kColorBTNAzulL,
                    ),
                    //onPressed: () => _consultarSesion(),
                    onPressed: null,
                    child: Text('Modificar turno'),
                  ),
                  Visibility(
                    visible: _isSuccess,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kColorBTNRojoB,
                        textStyle: const TextStyle(color: kColorWhite)
                      ),
                      onPressed: () => _cerrar(),
                      child: Text('Cerrar turno'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        )
    );
  }


  Future<void> _consultarSesion() async {
    _sessionId = await Util.storage.read(key: "sessionId");
    String? pass = await Util.storage.read(key: "token");
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String userName = prefs.getString('telefono')!;

    sessionTEC.text = _sessionId!;
    print(_sessionId);
    print(pass);
    print(userName);

    GetCashierSessionInfoService cashierSessionInfoService = new GetCashierSessionInfoService();
    Response? response =
        await cashierSessionInfoService.GetCashierSessionInfo(
            userName, pass!,_sessionId!);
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
        getSessionInfoResult = GetSessionInfoResult
            .fromJson(data["soap:Envelope"]
        ["soap:Body"]["GetCashierSessionInfoResponse"]["GetCashierSessionInfoResult"]);
        await Util.storage.write(key: "sessionId", value: jsonEncode(getSessionInfoResult.sessionId));

    if (getSessionInfoResult.errorCode == 0) {
          print("Folio sesion:" );
          print(getSessionInfoResult.folioSerie);
          print(getSessionInfoResult.sessionId);
          setState(() {
            _isSuccess = !_isSuccess;
            _isUpdate = true;
            cantTicketTEC.text = getSessionInfoResult.cantTicketCreated.toString();
            fechaTEC.text = getSessionInfoResult.dateTimeOpen.toString();
            montoTEC.text = getSessionInfoResult.cashTheoreticalAmount.toString();
          });
        }
        else {
          print("no se pudo encontrar el folio");
          print(getSessionInfoResult.errorMessage );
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

    print(sessionn);
    print(pass);
    print(userName);

    CloseCashierSessionService cashierSessionService = new CloseCashierSessionService();
    Response? response =
    await cashierSessionService.closeCashierSession(
        userName, pass!,sessionn!,
        getSessionInfoResult.cashTheoreticalAmount.toString(),
        getSessionInfoResult.creditCardAmount.toString(),
        getSessionInfoResult.handPayAmount.toString());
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
        CloseSessionResult closeSessionResult = CloseSessionResult
            .fromJson(data["soap:Envelope"]
        ["soap:Body"]["CloseCashierSessionResponse"]["CloseCashierSessionResult"]);

        /*
        mandar el _isSuccess y _isError a la pantalla de admin_turno para que muestre los mensajes
        de que se ce serro o no correctamente el turno
         */
        if (closeSessionResult.errorCode == 0) {
          print("Turno cerrado:" );
          print(closeSessionResult.sessionId);
          await Util.storage.write(key: "sessionId", value: jsonEncode(closeSessionResult.sessionId));

          Navigator.of(context).pushNamed('/turnoResultado', arguments: {
            "succes": true,
            "action": "cerrar"
          });

        } else {
          print("no se pudo cerrar el turno");//
          print(closeSessionResult.errorMessage );

          Navigator.of(context).pushNamed('/turnoResultado', arguments: {
            "succes": false,
            "action": "cerrar"
          });
        }
      }
    }
  }

  void requestFocus(BuildContext context, FocusNode focusNode) {
    FocusScope.of(context).requestFocus(focusNode);
  }

}
