import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:promos/src/components/responses/response_generic.dart';
import 'package:promos/src/components/services/password_service.dart';
import 'package:promos/src/components/util.dart';
import 'package:promos/src/screens/models/button_green_model.dart';
import 'package:sizer/sizer.dart';
import '../constants.dart';
import 'footer.dart';

class NewPasswordPage extends StatefulWidget {
  final int telefono;
  NewPasswordPage(this.telefono);
  @override
  _NewPasswordPageState createState() => _NewPasswordPageState(this.telefono);
}

class _NewPasswordPageState extends State<NewPasswordPage> {
  late GlobalKey<FormState> _formKey;
  late TextEditingController _pass;
  late TextEditingController _confirmPass;
  late String _password;
  late bool _obscurePass;
  late bool _obscureConfirmPass;
  late int telefono;
  late bool _loading;
  var onPressedSavePass;
  late bool _pasEmpty;
  late bool _confirmPassEmpty;
  late FocusNode passwordConfirnmFocus;
  late FocusNode passwordFocus;

  _NewPasswordPageState(this.telefono);

  @override
  void initState() {
    _formKey = GlobalKey<FormState>();
    _pass = TextEditingController();
    _confirmPass = TextEditingController();
    _obscurePass = true;
    _obscureConfirmPass = true;
    _loading = false;
    _pasEmpty = false;
    _confirmPassEmpty = false;
    passwordConfirnmFocus = new FocusNode();
    passwordFocus = new FocusNode();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (!_loading) {
      onPressedSavePass = () => _savePass(context);
    } else {
      onPressedSavePass = null;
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
                  "Restablecer contraseña",
                  style: TextStyle(
                      fontSize: 18.0.sp,
                      color: Color(0xff222b45),
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          _getCardForm(context),
          ButtonGreenModel(
              textButton: _loading ? "GUARDANDO..." : "GUARDAR",
              onPressedButton: onPressedSavePass,
              loading: _loading),
        ],
      ),
    );
  }

  Widget _getCardForm(BuildContext context) {
    return Column(
      children: <Widget>[
        Padding(
          padding: EdgeInsets.only(
              right: 8.0.w, left: 8.0.w, bottom: 2.0.h, top: 2.0.h),
          child: Form(
              key: _formKey,
              child: Column(
                children: <Widget>[
                  Container(
                      child: TextFormField(
                        enabled: !_loading,
                        controller: _pass,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            setState(() {
                              _pasEmpty = true;
                            });
                            return "Contraseña obligatoria";
                          } else {
                            setState(() {
                              _pasEmpty = false;
                            });
                          }
                          return null;
                        },
                        focusNode: this.passwordFocus,
                        onEditingComplete: () =>
                            requestFocus(context, passwordConfirnmFocus),
                        textInputAction: TextInputAction.next,
                        inputFormatters: [
                          LengthLimitingTextInputFormatter(30),
                          FilteringTextInputFormatter.deny(RegExp(r"\s"))
                        ],
                        style: TextStyle(fontSize: 11.0.sp),
                        decoration: InputDecoration(
                            errorStyle: TextStyle(
                              fontSize: 10.0.sp,
                              color: kColorWrongField,
                            ),
                            errorBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                    color: kColorWrongField, width: 2.0)),
                            contentPadding: EdgeInsets.only(
                                left: 3.0.w, top: 1.0.h, bottom: 1.0.h),
                            fillColor: kColorWhite,
                            filled: true,
                            hintText: "*Nueva contraseña",
                            hintStyle: TextStyle(
                              fontSize: 11.0.sp,
                              color: kColorDarkGray,
                            ),
                            suffixIcon: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                IconButton(
                                  padding: EdgeInsets.all(0),
                                  onPressed: () => _toggle(),
                                  icon: Icon(
                                    !_obscurePass
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                    size: 6.0.w,
                                    color: _pasEmpty
                                        ? kColorWrongField
                                        : kColorDarkBlue,
                                  ),
                                ),
                                Padding(
                                    padding: EdgeInsets.only(right: 3.3.w),
                                    child: Icon(
                                      Icons.lock,
                                      color: _pasEmpty
                                          ? kColorWrongField
                                          : kColorDarkBlue,
                                      size: 6.0.w,
                                    )),
                              ],
                            )),
                        obscureText: _obscurePass,
                        autocorrect: false,
                        enableSuggestions: false,
                      ),
                      margin: EdgeInsets.only(bottom: 2.0.h)),
                  Container(
                    child: TextFormField(
                      enabled: !_loading,
                      controller: _confirmPass,
                      // ignore: missing_return
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          setState(() {
                            _confirmPassEmpty = true;
                          });
                          return "Confirmación obligatoria";
                        }
                        if (value != _pass.text) {
                          setState(() {
                            _confirmPassEmpty = true;
                          });
                          return "La contraseña no coincide";
                        }
                      },
                      focusNode: this.passwordConfirnmFocus,
                      onSaved: (value) => _password = value!.trim(),
                      textInputAction: TextInputAction.next,
                      inputFormatters: [
                        LengthLimitingTextInputFormatter(30),
                        FilteringTextInputFormatter.deny(RegExp(r"\s"))
                      ],
                      style: TextStyle(fontSize: 11.0.sp),
                      decoration: InputDecoration(
                          errorStyle: TextStyle(
                            fontSize: 10.0.sp,
                            color: kColorWrongField,
                          ),
                          errorBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                  color: kColorWrongField, width: 2.0)),
                          contentPadding: EdgeInsets.only(
                              left: 3.0.w, top: 1.0.h, bottom: 1.0.h),
                          fillColor: kColorWhite,
                          filled: true,
                          hintText: "*Confirmar contraseña",
                          hintStyle: TextStyle(
                            fontSize: 11.0.sp,
                            color: kColorDarkGray,
                          ),
                          suffixIcon: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              IconButton(
                                padding: EdgeInsets.all(0),
                                onPressed: () => _toggleConfirm(),
                                icon: Icon(
                                  !_obscureConfirmPass
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  size: 6.0.w,
                                  color: _confirmPassEmpty
                                      ? kColorWrongField
                                      : kColorDarkBlue,
                                ),
                              ),
                              Padding(
                                  padding: EdgeInsets.only(right: 3.3.w),
                                  child: Icon(
                                    Icons.lock,
                                    color: _confirmPassEmpty
                                        ? kColorWrongField
                                        : kColorDarkBlue,
                                    size: 6.0.w,
                                  )),
                            ],
                          )),
                      obscureText: _obscureConfirmPass,
                      autocorrect: false,
                      enableSuggestions: false,
                    ),
                  ),
                ],
              )),
        ),
      ],
    );
  }

  void _toggleConfirm() {
    setState(() => _obscureConfirmPass = !_obscureConfirmPass);
  }

  void _toggle() {
    setState(() => _obscurePass = !_obscurePass);
  }

  void requestFocus(BuildContext context, FocusNode focusNode) {
    FocusScope.of(context).requestFocus(focusNode);
  }

  _savePass(BuildContext context) async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState?.save();
      setState(() => _loading = true);
      PasswordService passwordService = new PasswordService();
      ResponseGeneric? response =
          await passwordService.savePass(telefono, _password);

      if (response != null) {
        if (response.status == "true") {
          setState(() => _loading = false);
          await Util.showAlertDialog(context, "Contraseña cambiada",
              "La contraseña se ha modificado correctamente, deberá iniciar sesión.");
          //Navigator.of(context).pushNamedAndRemoveUntil('/', (Route<dynamic> route) => false);
          Util.cerrarSession(context);
        } else {
          setState(() => _loading = false);
          //print("algo salio mal con la carga de imagenes");
          //print(response.message);
          Util.showAlertDialog(context, "Error", response.message);
        }
      } else {
        setState(() => _loading = false);
        Util.showServiceNotAvailable(context);
      }
    }
  }
}
