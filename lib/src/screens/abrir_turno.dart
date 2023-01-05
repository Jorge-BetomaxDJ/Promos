import 'dart:convert';

import 'package:http/http.dart';
import 'package:promos/src/components/responsesSOAP/open_session_result.dart';
import 'package:promos/src/constants.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';
import 'package:xml/xml.dart';
import 'package:xml2json/xml2json.dart';

import '../components/services/open_cashier_session_service.dart';
import '../components/util.dart';
import 'footer.dart';
import 'models/appBarModel.dart';


class AbrirTurno extends StatefulWidget {
  const AbrirTurno({super.key});
  @override
  _AbrirTurnoState createState() => _AbrirTurnoState();
}

class _AbrirTurnoState extends State<AbrirTurno> {
  late FocusNode sessionFocus;
  late  bool _isSuccess = false;
  late  bool _isError = false;

  final folioTEC = TextEditingController();
  late String? _folio = "";
  final numeroComienzoTEC = TextEditingController();
  late String? _numeroComienzo = "";
  final montoTEC = TextEditingController();
  late String? _monto = "";


  var _errorMessage;

  @override
  void initState() {
    sessionFocus = new FocusNode();
    super.initState();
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
            title: "ABRIR TURNO",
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
                Form(
                autovalidateMode: AutovalidateMode.always,
                onChanged: () {
                  Form.of(primaryFocus!.context!)?.save();
                },
                        child: Column(
                          children:[
                            Row(
                              children: [
                                Expanded(
                                    child: Text(
                                      'Folio Serie',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(color: kColorTextLabel, fontSize: 20),
                                    )
                                ),
                                Expanded(
                                  child: TextFormField(
                                      controller: folioTEC,
                                      onSaved: (value) {
                                        _folio = value!;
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
                                  child: Text('Número inicio folio', textAlign: TextAlign.right, style: TextStyle(color: kColorTextLabel, fontSize: 20),)
                                ),
                                Expanded(
                                  child: TextFormField(
                                    controller: numeroComienzoTEC,
                                    onSaved: (value) {
                                      _numeroComienzo = value!;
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
                                  child: Text('Monto', textAlign: TextAlign.right, style: TextStyle(color: kColorTextLabel, fontSize: 20)),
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
                                      return null;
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
                    onPressed: _isSuccess ? null : () => _abrir(),
                    child: Text('Abrir Nuevo Turno'),
                  ),
                  Visibility(
                    visible: _isSuccess,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        IconButton(
                          icon: const Icon(Icons.check_circle),
                          color: Colors.green,
                          onPressed: () {},
                        ),
                        Text("TURNO NUEVO CREADO CORRECTAMENTE"),
                      ],
                    ),
                  ),
                  Visibility(
                    visible: _isError,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        IconButton(
                          icon: const Icon(Icons.cancel),
                          color: Colors.red,
                          onPressed: () {},
                        ),
                        Text("NO SE PUDO CREAR TURNO"),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        )
    );
  }

  Future<void> _abrir() async {
    if (!_monto!.isEmpty){
      String? sessionn = await Util.storage.read(key: "sessionId");
      String? pass = await Util.storage.read(key: "token");
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String userName = prefs.getString('telefono')!;

      print(sessionn);
      print(pass);
      print(userName);

      OpenCashierSessionService openCashierSessionService = new OpenCashierSessionService();
      Response? response = await openCashierSessionService.penCashierSession(
          userName, pass!,
          _monto!, _folio!, _numeroComienzo!);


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

          OpenSessionResponse openSessionResponse = OpenSessionResponse
              .fromJson(data["soap:Envelope"]
          ["soap:Body"]["OpenCashierSessionResponse"]["OpenCashierSessionResult"]);
          await Util.storage.write(key: "sessionId", value: jsonEncode(openSessionResponse.sessionId));
          /*
          mandar el _isSuccess y _isError a la pantalla de admin_turno para que muestre los mensajes
          de que se ce serro o no correctamente el turno
           */
          if (openSessionResponse.errorCode == 0) {
            print("Turno Creado correctamente:" );
            print(openSessionResponse.folioSerie);
            setState(() {
              _isSuccess = !_isSuccess;
            });
            Navigator.of(context).pushNamed('/turnoResultado', arguments: {
              "succes": true,
              "action": "crear"
            });
          } else {
            print("no se pudo cerrar el turno");//
            print(openSessionResponse.errorMessage );
            setState(() {
                _errorMessage = openSessionResponse.errorMessage;
                _isError = !_isError;
            });
            Navigator.of(context).pushNamed('/turnoResultado', arguments: {
              "succes": false,
              "action": "crear"
            });
          }
        }
      }
    }

  }

  void requestFocus(BuildContext context, FocusNode focusNode) {
    FocusScope.of(context).requestFocus(focusNode);
  }

}
