import 'dart:convert';

import 'package:http/http.dart';
import 'package:promos/src/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
  late  bool _isUpdate = false;
  late String _session;
  late bool _isEmptySession=false;
  late FocusNode sessionFocus;
  final session = TextEditingController();
  late  bool _isSuccess = false;
  late  bool _isError = false;

  @override
  void initState() {
    _sessionb = false;
    _session = "";
    sessionFocus = new FocusNode();
    super.initState();

  }
  var _errorMessage;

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
          backgroundColor: Colors.transparent,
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
              decoration: kColorBodyScreen,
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
                      controller: session,
                      enabled: !_sessionb,
                      onSaved: (value) {
                        _session = value!;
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
                    child: Container(
                      child: Text(
                        "Ingrese el número de Folio",
                        style: TextStyle(fontSize: 14.0.sp, color: kColorWhite),
                      ),
                      margin: EdgeInsets.only(bottom: 1.30.h, top: 5.20.h),
                    ),
                  ),
                  TextButton(
                    style: ButtonStyle(
                      foregroundColor: MaterialStateProperty.all<Color>(Colors.blue),
                    ),
                    onPressed: () => _modificar(),
                    child: Text('Modificar turno'),
                  ),
                  Visibility(
                    visible: _isSuccess,
                    child: TextButton(
                      style: ButtonStyle(
                        foregroundColor: MaterialStateProperty.all<Color>(Colors.red),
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


  Future<void> _modificar() async {
    String? sessionn = await Util.storage.read(key: "cliente");
    String? pass = await Util.storage.read(key: "token");
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String userName = prefs.getString('telefono')!;

    print(sessionn);
    print(pass);
    print(userName);
    print(_session);

    GetCashierSessionInfoService cashierSessionInfoService = new GetCashierSessionInfoService();
    Response? response =
        await cashierSessionInfoService.GetCashierSessionInfo(
            userName, pass!,sessionn!);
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
        GetSessionInfoResult getSessionInfoResult = GetSessionInfoResult
            .fromJson(data["soap:Envelope"]
        ["soap:Body"]["GetCashierSessionInfoResponse"]["GetCashierSessionInfoResult"]);
        await Util.storage.write(
            key: "cliente", value: jsonEncode(getSessionInfoResult.sessionId));

    if (getSessionInfoResult.errorCode == 0) {
          print("Folio ticket:" );
          print(getSessionInfoResult.folioSerie);
          setState(() {
            _isSuccess = !_isSuccess;
          });
        }
        else {
          print("no se pudo encontrar el folio");
          print(getSessionInfoResult.errorMessage );
          setState(() {
            _errorMessage = getSessionInfoResult.errorMessage;
            _isError = !_isError;
          });
        }
      }
    }
  }
  Future<void> _cerrar() async {
    String? sessionn = await Util.storage.read(key: "cliente");
    String? pass = await Util.storage.read(key: "token");
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String userName = prefs.getString('telefono')!;

    print(sessionn);
    print(pass);
    print(userName);

    CloseCashierSessionService cashierSessionService = new CloseCashierSessionService();
    Response? response =
    await cashierSessionService.closeCashierSession(
        userName, pass!,"ticketNumber",sessionn!,
        "cashAmountAmount","creditCardAmount","handPayAmount");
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
        ["soap:Body"]["CloseCashierSessionResponse "]["CloseCashierSessionResult"]);
        await Util.storage.write(
            key: "cliente", value: jsonEncode(closeSessionResult.sessionId));
        /*
        mandar el _isSuccess y _isError a la pantalla de admin_turno para que muestre los mensajes
        de que se ce serro o no correctamente el turno
         */
        if (closeSessionResult.errorCode == 0) {
          print("Folio ticket cerrado:" );
          print(closeSessionResult.folioSerie);

        }
        else {
          print("no se pudo cerrar el turno");//
          print(closeSessionResult.errorMessage );
          setState(() {
            _errorMessage = closeSessionResult.errorMessage;
            _isError = !_isError;
          });
        }
      }
    }
  }
  void requestFocus(BuildContext context, FocusNode focusNode) {
    FocusScope.of(context).requestFocus(focusNode);
  }

}
