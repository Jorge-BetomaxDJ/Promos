import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:promos/src/components/services/security_code.dart';
import 'package:promos/src/components/util.dart';
import 'package:promos/src/components/verifyCode_arguments.dart';
import 'package:promos/src/screens/models/button_green_model.dart';
import 'package:http/http.dart';
import 'package:sizer/sizer.dart';
import '../constants.dart';
import 'footer.dart';

class ResetPassword extends StatefulWidget {
  @override
  _ResetPasswordState createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  late bool _loading;
  var onPressedSendSMS;
  late int _telefono;
  late GlobalKey<FormState> _formKey;
  var _errorMessage;
  late bool _celularEmpty;

  @override
  void initState() {
    _formKey = GlobalKey<FormState>();
    _loading = false;
    _errorMessage = null;
    _celularEmpty = false;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (!_loading) {
      onPressedSendSMS = () => _sendSms(context);
    } else {
      onPressedSendSMS = null;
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
    return SingleChildScrollView(
      child: Column(
        children: <Widget>[
          Container(
            color: Color(0xffc5cee0),
            padding: EdgeInsets.only(bottom: 1.0.h),
            width: 100.0.w,
            height: 8.5.h,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  "Reiniciar contraseña",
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
                        _celularEmpty = true;
                      });
                      return "Celular obligatorio";
                    } else {
                      setState(() {
                        _celularEmpty = false;
                      });
                    }
                    return null;
                  },
                  onSaved: (value) {
                    _celularEmpty = false;
                    _telefono = int.parse(value!.trim());
                  },
                  textInputAction: TextInputAction.next,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    LengthLimitingTextInputFormatter(10),
                    FilteringTextInputFormatter.digitsOnly
                  ],
                  style: TextStyle(fontSize: 11.0.sp),
                  decoration: InputDecoration(
                      errorStyle:
                          TextStyle(fontSize: 10.0.sp, color: kColorWrongField),
                      errorBorder: OutlineInputBorder(
                          borderSide:
                              BorderSide(color: kColorWrongField, width: 2.0)),
                      contentPadding: EdgeInsets.only(
                          left: 3.0.w, top: 1.0.h, bottom: 1.0.h),
                      fillColor: kColorWhite,
                      filled: true,
                      hintText: "*Celular registrado",
                      hintStyle: TextStyle(
                        fontSize: 11.0.sp,
                        color: kColorDarkGray,
                      ),
                      suffixIcon: Padding(
                          padding: EdgeInsets.only(right: 3.3.w),
                          child: Icon(
                            Icons.smartphone,
                            color: _celularEmpty
                                ? kColorWrongField
                                : kColorDarkBlue,
                            size: 6.0.w,
                          ))),
                ),
                margin: EdgeInsets.only(
                    bottom: 4.0.h, top: 5.0.h, right: 8.0.w, left: 8.0.w)),
          ),
          _errorMessage != null
              ? Container(
                  child: Text(
                  _errorMessage,
                  style: TextStyle(color: kColorWrongField, fontSize: 10.0.sp),
                ))
              : Container(),
          Container(
            margin: EdgeInsets.only(top: 2.0.h),
            width: 60.0.w,
            child: Center(
              child: Text(
                '*Se enviará un código de seguridad vía sms, para poder cambiar su contraseña.',
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 11.0.sp,
                    color: kColorWhite,
                    fontStyle: FontStyle.italic),
              ),
            ),
          ),
          ButtonGreenModel(
              textButton: _loading ? "ENVIANDO..." : "ENVIAR SMS",
              onPressedButton: onPressedSendSMS,
              loading: _loading),
        ],
      ),
    );
  }

  Future<void> _sendSms(BuildContext context) async {
    if (_formKey.currentState!.validate()) {
      setState(() => _loading = true);
      _formKey.currentState?.save();
      SecurityCode securityCode = new SecurityCode();
      Response? response = await securityCode.generateCode(_telefono, 2);
      if (response != null) {
        if (response.statusCode == 200) {
          setState(() => _loading = false);
          VerifyCodeArguments verifyCodeArguments =
              new VerifyCodeArguments(null, _telefono, 2);
          Navigator.of(context)
              .pushNamed("/verifyCode", arguments: verifyCodeArguments);
        } else {
          _errorMessage = "Ingrese un número celular registrado ";
          setState(() => _loading = false);
        }
      } else {
        setState(() => _loading = false);
        Util.showServiceNotAvailable(context);
      }
    }
  }
}
