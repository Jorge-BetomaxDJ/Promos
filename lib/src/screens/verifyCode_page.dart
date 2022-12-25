import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:promos/src/components/entities/cliente_register.dart';
import 'package:promos/src/components/responses/response_generic.dart';
import 'package:promos/src/components/services/security_code.dart';
import 'package:promos/src/components/util.dart';
import 'package:promos/src/components/verifyCode_arguments.dart';
import 'package:promos/src/screens/models/button_green_model.dart';
import 'package:http/http.dart';
import 'package:sizer/sizer.dart';
import '../constants.dart';
import 'footer.dart';

class VerifyCodePage extends StatefulWidget {
  final VerifyCodeArguments verifyCodeArguments;
  VerifyCodePage(this.verifyCodeArguments);
  @override
  _VerifyCodePageState createState() =>
      _VerifyCodePageState(this.verifyCodeArguments);
}

class _VerifyCodePageState extends State<VerifyCodePage> {
  late VerifyCodeArguments verifyCodeArguments;
  late bool _loading;
  late String _code;
  var _errorVerify;
  var onPressedVerify;
  late bool _generando;
  late int _intents;
  late GlobalKey<FormState> _formKey;
  late bool _codeEmpty;
  late FocusNode codeFocus;

  _VerifyCodePageState(this.verifyCodeArguments);

  @override
  void initState() {
    _formKey = GlobalKey<FormState>();
    _intents = 0;
    _loading = false;
    _errorVerify = null;
    _generando = false;
    _codeEmpty = false;
    codeFocus = new FocusNode();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (!_loading) {
      onPressedVerify = () => _verifyCode(context);
    } else {
      onPressedVerify = null;
    }
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Container(decoration: kColorBodyScreen),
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
          persistentFooterButtons: [Footer(false)],
        )
      ],
    );
  }

  Widget _getBody(BuildContext context) {
    return Column(
      children: [
        SingleChildScrollView(
          child: Column(
            children: <Widget>[
              Container(
                color: kColorGray,
                padding: EdgeInsets.only(bottom: 1.0.h),
                width: 100.0.w,
                height: 8.5.h,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      "Verificación",
                      style: TextStyle(
                          fontSize: 18.0.sp,
                          color: Color(0xff222b45),
                          fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              Form(
                key: _formKey,
                child: Container(
                    child: TextFormField(
                      enabled: !_loading,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          setState(() {
                            _codeEmpty = true;
                            FocusScope.of(context).requestFocus(this.codeFocus);
                          });
                          return "Código obligatorio";
                        } else {
                          setState(() {
                            _codeEmpty = false;
                          });
                        }
                        return null;
                      },
                      focusNode: this.codeFocus,
                      onSaved: (value) {
                        _codeEmpty = false;
                        _code = value!.trim();
                      },
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        LengthLimitingTextInputFormatter(4),
                        FilteringTextInputFormatter.digitsOnly
                      ],
                      style: TextStyle(fontSize: 11.0.sp),
                      decoration: InputDecoration(
                          focusedErrorBorder: OutlineInputBorder(
                            borderSide:
                                BorderSide(color: kColorWrongField, width: 2.0),
                          ),
                          errorStyle: TextStyle(
                              fontSize: 10.0.sp, color: kColorWrongField),
                          errorBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                  color: kColorWrongField, width: 2.0)),
                          contentPadding: EdgeInsets.only(
                              left: 3.0.w, top: 1.0.h, bottom: 1.0.h),
                          fillColor: kColorWhite,
                          filled: true,
                          hintText: "Código de verificación",
                          hintStyle: TextStyle(
                            fontSize: 11.0.sp,
                            color: kColorDarkGray,
                          ),
                          suffixIcon: Padding(
                              padding: EdgeInsets.only(right: 3.3.w),
                              child: Icon(
                                Icons.smartphone,
                                color: _codeEmpty
                                    ? kColorWrongField
                                    : kColorDarkBlue,
                                size: 6.0.w,
                              ))),
                    ),
                    margin: EdgeInsets.only(
                        bottom: 4.0.h, top: 5.0.h, right: 8.0.w, left: 8.0.w)),
              ),
              _errorVerify != null
                  ? Container(
                      margin: EdgeInsets.only(top: 1.0.h),
                      child: Text(
                        _errorVerify,
                        style: TextStyle(
                            color: kColorWrongField, fontSize: 12.0.sp),
                      ),
                    )
                  : Container(),
              Container(
                margin: EdgeInsets.only(top: 2.0.h, bottom: 5.0.h),
                width: 60.0.w,
                child: Center(
                  child: Text(
                    'Ingrese el código que recibió via sms, si en más de 30 segundos no lo recibe, por favor genere uno nuevo.',
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 11.0.sp, color: kColorWhite),
                  ),
                ),
              ),
              ButtonGreenModel(
                  textButton: _loading ? "VERIFICANDO..." : "VERIFICAR CÓDIGO",
                  onPressedButton: onPressedVerify,
                  loading: _loading),
              Container(
                width: 60.0.w,
                margin: EdgeInsets.only(top: 5.0.h),
                child: Center(
                  child: Text(
                    '¿No recibió el código?',
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 8.0.sp, color: kColorDarkGray),
                  ),
                ),
              ),
              Container(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    TextButton(
                        child: Text(
                            _generando
                                ? "GENERANDO..."
                                : "GENERAR CÓDIGO NUEVO",
                            style: TextStyle(
                                color: kColorDarkGray, fontSize: 8.0.sp)),
                        onPressed:
                            _generando ? null : () => _generarCodigoNuevo(),
                        style: TextButton.styleFrom(padding: EdgeInsets.zero)),
                  ],
                ),
                decoration:
                    BoxDecoration(border: Border.all(color: kColorDarkGray)),
                margin: EdgeInsets.only(top: 2.0.h, left: 8.0.w, right: 8.0.w),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _verifyCode(BuildContext context) async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState?.save();
      print(_code);
      setState(() => _loading = true);
      SecurityCode securityCode = new SecurityCode();
      Response? response = await securityCode.verifyCode(
          verifyCodeArguments.telefono == null
              ? verifyCodeArguments.clienteRegister!.telefono
              : verifyCodeArguments.telefono!,
          _code,
          verifyCodeArguments.tipo);
      if (response != null && response.statusCode == 200) {
        ResponseGeneric? responseGeneric = ResponseGeneric.fromJson(
            jsonDecode(Util.utf8convert(response.body)));
        if (responseGeneric!.status == "false") {
          //el codigo no coincide
          setState(() => _loading = false);
          //print(responseGeneric.message);
          setState(() => _errorVerify = responseGeneric.message);
        } else {
          if (verifyCodeArguments.clienteRegister == null) {
            switch (verifyCodeArguments.tipo) {
              case 1:
                setState(() => _loading = false);
                ClienteRegister clienteRegister = new ClienteRegister();
                clienteRegister.telefono = verifyCodeArguments.telefono!;
                Navigator.of(context)
                    .pushNamed("/uploadDocuments", arguments: clienteRegister);
                break;
              case 2:
                setState(() => _loading = false);
                Navigator.of(context).pushNamed("/newPassword",
                    arguments: verifyCodeArguments.telefono);
                break;
            }
          } else {
            setState(() => _loading = false);
            Navigator.of(context).pushNamed("/uploadDocuments",
                arguments: verifyCodeArguments.clienteRegister);
          }
        }
      } else {
        setState(() => _loading = false);
        Util.showServiceNotAvailable(context);
      }
    }
  }

  Future<void> _generarCodigoNuevo() async {
    if (_intents > 3) {
      Util.cerrarSession(context);
      //Navigator.of(context).pushNamedAndRemoveUntil('/', (Route<dynamic> route) => false);
    } else {
      setState(() => _generando = true);
      SecurityCode securityCode = new SecurityCode();
      Response? response = await securityCode.generateCode(
          verifyCodeArguments.telefono == null
              ? verifyCodeArguments.clienteRegister!.telefono
              : verifyCodeArguments.telefono!,
          verifyCodeArguments.tipo);
      if (response != null) {
        setState(() {
          _errorVerify = null;
          _generando = false;
          _intents++;
        });
      } else {
        setState(() => _generando = false);
        Util.showServiceNotAvailable(context);
      }
    }
  }
}
