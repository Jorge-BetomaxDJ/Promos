// ignore_for_file: library_private_types_in_public_api, no_logic_in_create_state, prefer_typing_uninitialized_variables, use_build_context_synchronously

import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart';
import 'package:promos/src/components/services/login_service.dart';
import 'package:promos/src/components/util.dart';
import 'package:promos/src/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';
import 'package:xml/xml.dart';
import 'package:xml2json/xml2json.dart';

import '../components/responsesSOAP/login_result.dart';

class LoginPage extends StatefulWidget {
  final String _deviceToken;
  const LoginPage(
    this._deviceToken, {
    Key? key,
  }) : super(key: key);
  @override
  _LoginPageState createState() => _LoginPageState(_deviceToken);
}

class _LoginPageState extends State<LoginPage> {
  late final String _deviceToken;
  _LoginPageState(this._deviceToken);

  late bool _loading;
  var onPressedLogin;
  late GlobalKey<FormState> _formKey;
  late String _password;
  late String _telefono;
  var _errorMessage;
  late FocusNode telefonoFocus;
  late FocusNode paswordFocus;
  late bool _isEmptyPhone;
  late bool _isEmptyPass;

  late bool _obscureConfirmPass;

  final tel = TextEditingController();
  final email = TextEditingController();

  @override
  void initState() {
    _formKey = GlobalKey<FormState>();
    _loading = false;
    _password = "";
    _errorMessage = null;
    telefonoFocus = FocusNode();
    paswordFocus = FocusNode();
    _isEmptyPhone = false;
    _isEmptyPass = false;
    _obscureConfirmPass = true;
    mostrarDatos();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (!_loading) {
      onPressedLogin = () => _login(context);
    } else {
      onPressedLogin = null;
    }
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Container(
          // color: Color(0xff2e3a59),
          decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage("assets/images/back.png"),
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter)),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          body: Center(
            child: FractionallySizedBox(
              widthFactor: 1.00, // between 0 and 1
              heightFactor: 1.00,
              alignment: Alignment.topCenter,
              child: _getBody(context),
            ),
          ),
        )
      ],
    );
  }

  Widget _getBody(BuildContext context) {
    return SingleChildScrollView(
      child: Column(children: <Widget>[
        Container(
          //width: 25.0.w,
          //height: 10.0.h,
          margin: EdgeInsets.only(top: 6.0.h),
          //color: Colors.green,
          child: const Text(
            "BIENVENIDO",
            textAlign: TextAlign.center,
            //overflow: TextOverflow.ellipsis,
            style: TextStyle(
                color: Color(0xFF6bf6ff),
                fontWeight: FontWeight.bold,
                fontSize: 30),
          ),
        ),
        Container(
          // width: 100.0.w,
          height: 8.0.h,
          padding: EdgeInsets.only(right: 7.5.w, left: 7.5.w, top: 1.0.h),
          margin: EdgeInsets.only(top: 7.0.h),
          child: const Text(
            "INICIE SESION CON SU CUENTA",
            textAlign: TextAlign.center,
            //overflow: TextOverflow.ellipsis,
            style: TextStyle(
                color: Color(0xFF6bf6ff),
                fontWeight: FontWeight.bold,
                fontSize: 20),
          ),
        ),
        Form(
          key: _formKey,
          child: Column(
            children: [
              Container(
                margin: EdgeInsets.only(bottom: 1.30.h, top: 5.20.h),
                child: Text(
                  "Usuario",
                  style: TextStyle(fontSize: 14.0.sp, color: kColorWhite),
                ),
              ),
              Container(
                margin: EdgeInsets.only(
                  bottom: 1.30.h,
                  left: 8.0.w,
                  right: 8.0.w,
                ),
                child: TextFormField(
                  controller: tel,
                  enabled: !_loading,
                  onSaved: (value) {
                    _telefono = value!.trim();
                    _isEmptyPhone = false;
                  },
                  // ignore: missing_return
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      setState(() {
                        _isEmptyPhone = true;
                      });
                      return "Usuario Requerido";
                    } else {
                      setState(() {
                        _isEmptyPhone = false;
                      });
                    }
                    return null;
                  },
                  focusNode: telefonoFocus,
                  onEditingComplete: () => requestFocus(context, paswordFocus),
                  // onEditingComplete: _clearError(),
                  //inputFormatters: [
                  //LengthLimitingTextInputFormatter(10),
                  //FilteringTextInputFormatter.digitsOnly
                  //],
                  style: TextStyle(fontSize: 14.0.sp, color: kColorDarkGray),
                  decoration: InputDecoration(
                      counterText: "",
                      errorStyle: TextStyle(
                        fontSize: 10.0.sp,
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
                      contentPadding: EdgeInsets.only(
                          top: 1.30.h, bottom: 1.30.h, left: 4.44.w),
                      fillColor: kColorWhite,
                      filled: true,
                      suffixIcon: Padding(
                        padding: EdgeInsets.only(right: 3.3.w),
                        child: Icon(
                          Icons.smartphone,
                          color: _isEmptyPhone
                              ? kColorWrongField
                              : kColorGreenButton,
                          size: 6.0.w,
                        ),
                      ),
                      // enabledBorder: OutlineInputBorder(
                      //     borderSide:
                      //         BorderSide(color: Colors.grey[400], width: 2.0)),
                      hintText: "Usuario",
                      hintStyle: TextStyle(
                          fontSize: 14.0.sp,
                          color: kColorDarkGray,
                          fontWeight: FontWeight.normal)),
                  keyboardType: TextInputType.emailAddress,
                ),
              ),
              Container(
                margin: EdgeInsets.only(bottom: 1.30.h),
                child: Text(
                  "Ingresa tu contraseña",
                  style: TextStyle(fontSize: 14.0.sp, color: kColorWhite),
                ),
              ),
              Container(
                margin: EdgeInsets.only(left: 8.0.w, right: 8.0.w),
                child: TextFormField(
                  obscureText: _obscureConfirmPass,
                  enabled: !_loading,
                  onSaved: (value) {
                    _password = value!;
                    _isEmptyPass = false;
                  },
                  // ignore: missing_return
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      setState(() {
                        _isEmptyPass = true;
                      });
                      return "Contraseña requerida";
                    } else {
                      setState(() {
                        _isEmptyPass = false;
                      });
                    }
                    return null;
                  },
                  focusNode: paswordFocus,
                  inputFormatters: [
                    LengthLimitingTextInputFormatter(30),
                    FilteringTextInputFormatter.deny(RegExp(r"\s"))
                  ],
                  style: TextStyle(fontSize: 14.0.sp, color: kColorDarkGray),
                  decoration: InputDecoration(
                      errorStyle: TextStyle(
                        fontSize: 10.0.sp,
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
                      contentPadding: EdgeInsets.only(
                          top: 1.30.h, bottom: 1.30.h, left: 4.44.w),
                      fillColor: kColorWhite,
                      filled: true,
                      suffixIcon: Padding(
                        padding: EdgeInsets.only(right: 3.3.w),
                        child: IconButton(
                          onPressed: () => _toggleConfirm(),
                          icon: Icon(
                            _obscureConfirmPass
                                ? Icons.visibility
                                : Icons.visibility_off,
                            color: _isEmptyPass
                                ? kColorWrongField
                                : kColorGreenButton,
                            size: 6.0.w,
                          ),
                        ),
                      ),
                      // enabledBorder: OutlineInputBorder(
                      //     borderSide:
                      //         BorderSide(color: Colors.grey[400], width: 2.0)),
                      hintText: "Contraseña",
                      hintStyle: TextStyle(
                          fontSize: 14.0.sp,
                          color: kColorDarkGray,
                          fontWeight: FontWeight.normal)),
                ),
              ),
              Container(
                margin: EdgeInsets.only(top: 3.50.h, right: 8.0.w, left: 8.0.w),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 1.55.h),
                    backgroundColor: kColorGreenButton,
                  ),
                  onPressed: onPressedLogin,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Text(
                        _loading ? "ENTRANDO..." : "Iniciar Sesion",
                        style: TextStyle(
                            color: kColorWhite,
                            fontSize: 11.0.sp,
                            fontWeight: FontWeight.bold),
                      ),
                      if (_loading)
                        Container(
                          height: 20,
                          width: 20,
                          margin: const EdgeInsets.only(left: 20),
                          child: const CircularProgressIndicator(
                              valueColor: AlwaysStoppedAnimation<Color>(
                                  kColorGreenButton)),
                        )
                    ],
                  ),
                ),
              ),
              Container(
                  margin: EdgeInsets.only(top: 1.0.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _errorMessage ?? "",
                        style: TextStyle(
                            color: kColorWrongField,
                            fontSize: 11.0.sp,
                            fontWeight: FontWeight.bold),
                      ),
                      _errorMessage != null
                          ? Padding(
                              padding: EdgeInsets.only(left: 2.0.w),
                              child: Icon(
                                Icons.error,
                                color: kColorWrongField,
                                size: 4.0.w,
                              ),
                            )
                          : Container(),
                    ],
                  )),
              /* Container(
                width: 74.0.w,
                child: Text(
                  "Ingresando a la aplicación acepta los terminos y condiciones de uso.",
                  style: TextStyle(fontSize: 11.0.sp, color: kColorDarkGray),
                  textAlign: TextAlign.center,
                ),
              ),*/
              Container(
                decoration:
                    BoxDecoration(border: Border.all(color: kColorDarkGray)),
                margin: EdgeInsets.only(top: 3.0.h, left: 8.0.w, right: 8.0.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    TextButton(
                      onPressed: () => _showForgotPass(context),
                      style: TextButton.styleFrom(padding: EdgeInsets.zero),
                      child: Text("¿Olvidó su contraseña?",
                          style: TextStyle(
                              color: const Color(0xFFd76b6b),
                              fontSize: 11.0.sp)),
                    ),
                  ],
                ),
              ),
              /*Container(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      primary: Color(0xff02a7e2),
                      padding: EdgeInsets.symmetric(vertical: 1.58.h)),
                  onPressed: () => _showFormRegistro(context),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Text("REGISTRARSE",
                          style: TextStyle(
                              fontSize: 11.0.sp,
                              fontWeight: FontWeight.bold,
                              color: kColorWhite)),
                    ],
                  ),
                ),
                margin: EdgeInsets.only(top: 2.0.h, right: 8.0.w, left: 8.0.w),
              ),*/
            ],
          ),
        ),
        Container(
          padding: EdgeInsets.only(right: 5.w, left: 5.w, top: 1.0.h),
          margin: EdgeInsets.only(top: 5.h),
          child: Row(
            children: [
              Container(
                width: 20.0.w,
                height: 8.h,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                      fit: BoxFit.scaleDown,
                      image: AssetImage("assets/images/prometeo_2_2.png")),
                ),
              ),
              Container(
                width: 60.0.w,
                height: 8.h,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                      fit: BoxFit.scaleDown,
                      image: AssetImage(
                          "assets/images/prometeo_it_solutions_2.png")),
                ),
              )
            ],
          ),
        )
      ]),
    );
  }

  Future<void> _login(BuildContext context) async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState?.save();
      setState(() => _loading = true);
      //String imeiNo = await DeviceInformation.deviceIMEINumber;
      //print("imeiNo: -----------------------------------");
      //print(imeiNo);
      LoginService loginService = LoginService();
      Response? response =
          await loginService.loginV(_telefono, _password, _deviceToken);
      if (response != null) {
        if (response.statusCode == 200) {
          guardarDatos(_telefono);
          //print(response.body);

          var xmlResponse = XmlDocument.parse(response.body);
          //print(xmlResponse);

          var xml2Json = Xml2Json();
          xml2Json.parse(xmlResponse.toString());
          if (kDebugMode) {
            print(xml2Json.xmlParserResult);
            print('XML string');
            print(xmlResponse.toString());
            print('');
          }

          // Transform to JSON using Badgerfish
          var json = xml2Json.toBadgerfish();
          if (kDebugMode) {
            print('Badgerfish');
            print('');
            print(json);
            print('');
          }

          // Transform to JSON using GData
          json = xml2Json.toGData();
          if (kDebugMode) {
            print('GData');
            print('');
            print(json);
            print('');
          }

          // Transform to JSON using Parker
          json = xml2Json.toParker();
          if (kDebugMode) {
            print('Parker');
            print('');
            print(json);
            print('');
          }

          // Transform to JSON using ParkerWithAttrs
          json = xml2Json.toParkerWithAttrs();
          if (kDebugMode) {
            print('ParkerWithAttrs');
            print('');
            print(json);
            print('');
          }

          // Transform to JSON using ParkerWithAttrs
          // A node in XML should be an array, but if there is only one element in the array,
          // it will only be parsed into an object, so we need to specify the node as an array
          json = xml2Json.toParkerWithAttrs(array: ['ValuesCatalog']);
          if (kDebugMode) {
            print('ParkerWithAttrs, specify the node as an array');
            print('');
            print(json);
          }

          var jsonResponse = xml2Json.toParker();
          //print("jsonResponse: -----------------------------------");
          //print(jsonResponse);

          var data = jsonDecode(jsonResponse);
          //print("data: -------------------------------------------");
          //print(data);

          if (kDebugMode) {
            print(
                "LoginResponse data: -------------------------------------------");
            print(data["soap:Envelope"]["soap:Body"]["LoginResponse"]);
          }
          LoginResult loginResult = LoginResult.fromJson(data["soap:Envelope"]
              ["soap:Body"]["LoginResponse"]["LoginResult"]);

          if (kDebugMode) {
            print("loginResult: -------------------------------------------");
            print(loginResult.toJson());
          }

          /*
          LoginResponse loginResponse = LoginResponse.fromJson(
              jsonDecode(Util.utf8convert(response.body)));
          print(loginResponse.toString());

           */

          if (loginResult.success!) {
            await Util.storage.write(key: "token", value: _password);
            await Util.storage.write(
                key: "sessionId", value: jsonEncode(loginResult.sessionId));
            //await Util.getDuracionSession("token");
            await Util.storage.write(key: "DURACION_SESSION", value: "10");
            await Util.storage.write(
                key: "infoUser", value: jsonEncode(loginResult.valuesCatalog));
            //await Util.getComisionBitmarcs(loginResponse.token);
            //await  Util.getComiaionBitmarcsEnvio(loginResponse.token);

            //String? pangeaInitSession = await Util.storage.read(key: "pangeaInitSession");
            //print("Pangea session: ----------------------------------------------");
            //print(pangeaInitSession);

            await Util.storage.write(key: "miInitSession", value: "true");
            Util.initializeTimer(context);

            SharedPreferences user = await SharedPreferences.getInstance();

            if ((user.getInt('firstLogin') ?? 0) == 0) {
              await user.setInt('firstLogin', 1);
              //Navigator.of(context).pushNamed("/introduction", arguments: loginResult);
              Navigator.of(context).pushNamed("/home", arguments: loginResult);
            } else {
              Navigator.of(context).pushNamed("/home", arguments: loginResult);
            }
            setState(() => _loading = false);
          } else {
            if (kDebugMode) {
              print("no logueado");
            }
            setState(() {
              _errorMessage = loginResult.errorMessage;
              _loading = false;
              _isEmptyPhone = true;
              _isEmptyPass = true;
            });
          }

          /*
          switch (loginResponse.status) {
            case 1: //success

              break;
            case 2: //no verificado
              print("no se ha verificado");

                setState(() => _loading = false);
                print("Servicio no disponible, no se pudo reenviar el codigo");
                Util.showServiceNotAvailable(context);

              break;
            case 3: //Sin documentos
              print("no ha subido sus documentos");
              setState(() => _loading = false);
              ClienteRegister clienteRegister = new ClienteRegister();
              clienteRegister.telefono = loginResponse.cliente.telefono;
              Navigator.of(context)
                  .pushNamed("/uploadDocuments", arguments: clienteRegister);
              break;
            case 4: //Documentos en evaluacion
              print("Aun no se validan sus documentos");
              setState(() => _loading = false);
              Navigator.of(context).pushNamed("/accountEvaluation",
                  arguments: {"rechazado": false, "clienteRegister": null});
              break;
            case 5: //Documentos rechazados
              print("Documentos rechazados");
              setState(() => _loading = false);
              ClienteRegister clienteRegister = new ClienteRegister();
              clienteRegister.telefono = loginResponse.cliente.telefono;
              Navigator.of(context).pushNamed("/accountEvaluation", arguments: {
                "rechazado": true,
                "clienteRegister": clienteRegister
              });
              break;
          }
          */
        } else {
          if (kDebugMode) {
            print("no logueado");
          }
          setState(() {
            _errorMessage = "Error de peticion";
            _loading = false;
            _isEmptyPhone = true;
            _isEmptyPass = true;
          });
        }
      } else {
        setState(() => _loading = false);
        if (kDebugMode) {
          print("Servicio no disponible");
        }
        Util.showServiceNotAvailable(context);
      }
    }
  }

  void _showForgotPass(BuildContext context) {
    Navigator.of(context).pushNamed('/resetPassword');
  }

  /*
  void _showFormRegistro(BuildContext context) {
    Navigator.of(context).pushNamed('/register');
  }
   */

  void requestFocus(BuildContext context, FocusNode focusNode) {
    FocusScope.of(context).requestFocus(focusNode);
  }

  void _toggleConfirm() {
    setState(() {
      _obscureConfirmPass = !_obscureConfirmPass;
    });
  }

  Future<void> guardarDatos(telefono) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('telefono', telefono.toString());
    // await prefs.setString('password', password);
  }

  //String password;
  late String telefono;

  Future<void> mostrarDatos() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    telefono = prefs.getString('telefono') ?? "";
    tel.text = telefono;
  }
}
