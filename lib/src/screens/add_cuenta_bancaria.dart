import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:promos/src/components/enums.dart';
import 'package:promos/src/components/requests/cuenta_bancaria_request.dart';
import 'package:promos/src/components/uppercase_custom.dart';
import 'package:promos/src/components/util.dart';
import 'package:promos/src/screens/confirmation_screen.dart';
import 'package:promos/src/screens/models/appBarModel.dart';
import 'package:promos/src/screens/models/button_green_model.dart';
import 'package:promos/src/screens/models/container_main_model.dart';

import 'package:sizer/sizer.dart';
import '../constants.dart';
import 'footer.dart';

class AddCuentaBancaria extends StatefulWidget {
  final from;
  AddCuentaBancaria(this.from);
  @override
  _AddCuentaBancariaState createState() => _AddCuentaBancariaState(this.from);
}

class _AddCuentaBancariaState extends State<AddCuentaBancaria> {
  late String _selectedMes;
  late String _selectedAnio;
  late CuentaBancariaRequest? cuentaBancariaRequest;
  late bool _loading;
  var onPressedGuardar;
  late bool addSuccess;

  late String _formCuenta;
  late String _formTitular;
  late String _formCodigoPostal;
  late String _cvv;

  late var _formKey = GlobalKey<FormState>();
  var from;
  _AddCuentaBancariaState(this.from);

  late bool _numeroTarjetaEmpty;
  late bool _titularEmpty;
  late bool _mesEmpty;
  late bool _yearEmpty;
  late bool _aliasEmpty;
  late bool _cvvEmpty;
  late bool _codigoPostalEmpty;

  late String? _formAlias;

  FocusNode? aliasFocus;
  FocusNode? numTarjetaFocus;
  FocusNode? titularFocus;
  FocusNode? mesFocus;
  FocusNode? yearFocus;
  FocusNode? cvvFocus;
  FocusNode? codigoPostalFocus;

  final tarjetaFormat = RegExp(
      r'^(?:4[0-9]{12}(?:[0-9]{3})?|[25][1-7][0-9]{14}|6(?:011|5[0-9][0-9])[0-9]{12}|3[47][0-9]{13}|3(?:0[0-5]|[68][0-9])[0-9]{11}|(?:2131|1800|35\d{3})\d{11})$');

  @override
  void initState() {
    addSuccess = false;
    _formKey = GlobalKey<FormState>();
    _loading = false;

    _numeroTarjetaEmpty = false;
    _titularEmpty = false;
    _mesEmpty = false;
    _yearEmpty = false;
    _aliasEmpty = false;
    _cvvEmpty = false;
    _codigoPostalEmpty = false;

    aliasFocus = new FocusNode();
    numTarjetaFocus = new FocusNode();
    titularFocus = new FocusNode();
    mesFocus = new FocusNode();
    yearFocus = new FocusNode();
    cvvFocus = new FocusNode();
    codigoPostalFocus = new FocusNode();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (!_loading) {
      onPressedGuardar = () => _saveCuenta(context);
    } else {
      onPressedGuardar = null;
    }
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Container(
          decoration: BoxDecoration(color: Color(0xff2e3a59)),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBarModel(
            title: "TARJETAS",
            description: "Administra tus tarjetas",
            iconAppBar: Icons.credit_card,
          ),
          body: Center(
            child: FractionallySizedBox(
              widthFactor: 1.00, // between 0 and 1
              heightFactor: 1.00,
              alignment: Alignment.topCenter,
              child:
                  addSuccess ? _getBodySuccess(context) : _getDetect(context),
            ),
          ),
          persistentFooterButtons: [Footer(true)],
        )
      ],
    );
  }

  Widget? _getBodySuccess(BuildContext context) {
    switch (from) {
      case RegistrarCuenta.flujoTarjetas:
        return ConfirmationScreen(
            titleScreen: "Alta de cuenta bancaria",
            bodyTitleInformation: "Cuenta bancaria registrada exitosamente.",
            bodyInformation: "¿Qué desea hacer?",
            onPressedFirstButton: () {
              Navigator.of(context).popAndPushNamed("/home");
            },
            textFirstButton: "IR AL MENÚ PRINCIPAL",
            iconFirstButton: Icons.home,
            onPressedSecondButton: () {
              Navigator.of(context).popAndPushNamed("/adminCuentasCliente");
            },
            textSecondButton: "VOLVER A SECCIÓN DE TARJETAS",
            iconSecondButton: Icons.payment);
      case RegistrarCuenta.flujoContratarCuenta:
        return ConfirmationScreen(
            titleScreen: "Contratación de cuenta",
            titleBodyScreen: "Solicita aquí tu cuenta bancaria",
            bodyTitleInformation: "Cuenta bancaria registrada exitosamente.",
            bodyInformation: "¿Qué desea hacer?",
            onPressedFirstButton: () {
              Navigator.of(context).popAndPushNamed("/home");
            },
            textFirstButton: "IR AL MENÚ PRINCIPAL",
            iconFirstButton: Icons.home,
            onPressedSecondButton: () {
              Navigator.of(context).pop();
            },
            textSecondButton: "SEGUIR EN CONTRATACIÓN DE CUENTA",
            iconSecondButton: Icons.payment);
      case RegistrarCuenta.flujoEnvio:
        return ConfirmationScreen(
            titleScreen: "Envío de dinero",
            titleBodyScreen: "Realiza el envío de dinero en esta sección",
            bodyTitleInformation: "Cuenta bancaria registrada exitosamente.",
            bodyInformation: "¿Qué desea hacer?",
            onPressedFirstButton: () {
              Navigator.of(context).popAndPushNamed("/home");
            },
            textFirstButton: "IR AL MENÚ PRINCIPAL",
            iconFirstButton: Icons.home,
            onPressedSecondButton: () {
              Navigator.of(context).pop();
            },
            textSecondButton: "SEGUIR EN ENVÍO DE DINERO",
            iconSecondButton: Icons.swap_horiz);
    }
    return null;
  }

  Widget _getBody(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: <Widget>[
          ContainerMainModel(
            titleScreen: "Alta de cuenta bancaria",
            titleBodyScreen: '',
          ),
          Container(
            height: 56.0.h,
            child: Column(
              children: <Widget>[
                Expanded(
                  child: _getBodyCard(context),
                ),
              ],
            ),
          ),
          ButtonGreenModel(
              textButton: _loading ? "GUARDANDO..." : "ALTA DE TARJETA",
              onPressedButton: onPressedGuardar,
              loading: _loading)
        ],
      ),
    );
  }

  Widget _getDetect(BuildContext context) {
    // Nuestro GestureDetector envuelve body
    return GestureDetector(
        onTap: () {
          final FocusScopeNode focus = FocusScope.of(context);
          if (!focus.hasPrimaryFocus && focus.hasFocus) {
            FocusManager.instance.primaryFocus?.unfocus();
          }
        },
        child: _getBody(context));
  }

  Widget _getBodyCard(BuildContext context) {
    return SingleChildScrollView(
      child: Form(
        key: _formKey,
        child: Container(
          margin: EdgeInsets.only(top: 3.5.h, left: 6.6.w, right: 6.6.w),
          child: Column(
            children: [
              Container(
                  child: TextFormField(
                    onSaved: (value) {
                      _formAlias = value?.trim();
                      _aliasEmpty = false;
                    },
                    // ignore: missing_return
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        setState(() {
                          _aliasEmpty = true;
                          FocusScope.of(context).requestFocus(this.aliasFocus);
                        });
                        return "Alias obligatorio";
                      } else {
                        setState(() {
                          _aliasEmpty = false;
                        });
                      }
                    },
                    inputFormatters: [
                      UpperCaseTextFormater(),
                      LengthLimitingTextInputFormatter(20),
                      FilteringTextInputFormatter.allow(
                          RegExp(r"[a-zA-Z0-9]+|\s"))
                    ],
                    focusNode: this.aliasFocus,
                    onEditingComplete: () =>
                        requestFocus(context, numTarjetaFocus!),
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
                        enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: Color.fromRGBO(201, 201, 204, 1),
                                width: 2.0)),
                        hintText: "*Alias",
                        hintStyle: TextStyle(
                          fontSize: 11.0.sp,
                          color: kColorDarkGray,
                        ),
                        suffixIcon: Padding(
                          padding: EdgeInsets.only(right: 3.3.w),
                          child: Icon(
                            Icons.person,
                            color:
                                _aliasEmpty ? kColorWrongField : kColorDarkBlue,
                            size: 6.0.w,
                          ),
                        )),
                  ),
                  margin: EdgeInsets.only(bottom: 2.0.h)),
              Column(
                children: <Widget>[
                  Container(
                      child: TextFormField(
                        keyboardType: TextInputType.number,
                        onSaved: (value) {
                          _formCuenta = value!;
                          _numeroTarjetaEmpty = false;
                        },
                        focusNode: this.numTarjetaFocus,
                        // ignore: missing_return
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            setState(() {
                              _numeroTarjetaEmpty = true;
                              FocusScope.of(context)
                                  .requestFocus(this.numTarjetaFocus);
                            });
                            return "Número de tarjeta obligatorio";
                          }
                          if (!tarjetaFormat.hasMatch(value)) {
                            setState(() {
                              FocusScope.of(context)
                                  .requestFocus(this.numTarjetaFocus);
                              _numeroTarjetaEmpty = true;
                            });
                            return "Ingrese una tarjeta válida";
                          }
                          /*if (value.length != 16) {
                                  setState(() {
                                    FocusScope.of(context)
                                        .requestFocus(this.numTarjetaFocus);
                                    _numeroTarjetaEmpty = true;
                                  });
                                  return "Número incorrecto";
                                }*/
                        },
                        onEditingComplete: () =>
                            requestFocus(context, titularFocus!),
                        inputFormatters: [
                          LengthLimitingTextInputFormatter(16),
                          FilteringTextInputFormatter.digitsOnly
                        ],
                        style: TextStyle(fontSize: 11.0.sp),
                        decoration: InputDecoration(
                            focusedErrorBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                  color: kColorWrongField, width: 2.0),
                            ),
                            errorStyle: TextStyle(
                              fontSize: 10.0.sp,
                              color: kColorWrongField,
                            ),
                            errorBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                    color: kColorWrongField, width: 2.0)),
                            fillColor: kColorWhite,
                            filled: true,
                            contentPadding: EdgeInsets.only(
                                left: 3.0.w, top: 1.0.h, bottom: 1.0.h),
                            hintText: "*No. de tarjeta",
                            hintStyle: TextStyle(
                              fontSize: 11.0.sp,
                              color: kColorDarkGray,
                            ),
                            suffixIcon: Padding(
                              padding: EdgeInsets.only(right: 3.3.w),
                              child: Icon(
                                Icons.credit_card,
                                color: _numeroTarjetaEmpty
                                    ? kColorWrongField
                                    : kColorDarkBlue,
                                size: 6.0.w,
                              ),
                            )),
                      ),
                      margin: EdgeInsets.only(bottom: 2.0.h)),
                  Container(
                      child: TextFormField(
                        onSaved: (value) {
                          _formTitular = value!;
                          _titularEmpty = false;
                        },
                        focusNode: this.titularFocus,
                        // ignore: missing_return
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            setState(() {
                              _titularEmpty = true;
                              FocusScope.of(context)
                                  .requestFocus(this.titularFocus);
                            });
                            return "Titular obligatorio";
                          } else {
                            setState(() {
                              _titularEmpty = false;
                            });
                          }
                        },
                        inputFormatters: [
                          UpperCaseTextFormater(),
                          LengthLimitingTextInputFormatter(100),
                          FilteringTextInputFormatter.allow(
                              RegExp(r"[a-zA-Z]+|\s"))
                        ],
                        onEditingComplete: () =>
                            requestFocus(context, mesFocus!),
                        style: TextStyle(fontSize: 11.0.sp),
                        decoration: InputDecoration(
                            focusedErrorBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                  color: kColorWrongField, width: 2.0),
                            ),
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
                            enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                    color: Color.fromRGBO(201, 201, 204, 1),
                                    width: 2.0)),
                            hintText: "*Titular",
                            hintStyle: TextStyle(
                              fontSize: 11.0.sp,
                              color: kColorDarkGray,
                            ),
                            suffixIcon: Padding(
                              padding: EdgeInsets.only(right: 3.3.w),
                              child: Icon(
                                Icons.person,
                                color: _titularEmpty
                                    ? kColorWrongField
                                    : kColorDarkBlue,
                                size: 6.0.w,
                              ),
                            )),
                      ),
                      margin: EdgeInsets.only(bottom: 1.0.h)),
                  Container(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Text(
                            "Expira:",
                            textAlign: TextAlign.end,
                            style: TextStyle(
                                color: kColorWhite,
                                fontSize: 11.0.sp,
                                fontWeight: FontWeight.bold),
                          )
                        ],
                      ),
                      margin: EdgeInsets.only(bottom: 1.0.h)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Container(
                        width: 40.0.w,
                        decoration: BoxDecoration(
                          color: kColorWhite,
                        ),
                        child: DropdownButtonHideUnderline(
                          child: ButtonTheme(
                            alignedDropdown: true,
                            child: Container(
                              child: DropdownButtonFormField(
                                onSaved: (value) => _mesEmpty = false,
                                focusNode: this.mesFocus,
                                validator: (value) {
                                  if (value == null) {
                                    setState(() {
                                      _mesEmpty = true;
                                      FocusScope.of(context)
                                          .requestFocus(this.mesFocus);
                                    });
                                    return "";
                                  } else {
                                    setState(() {
                                      _mesEmpty = false;
                                    });
                                  }
                                  return null;
                                },
                                hint: Text(
                                  "*Mes",
                                  style: TextStyle(
                                      fontSize: 11.0.sp, color: kColorDarkGray),
                                ),
                                isExpanded: true,
                                decoration: InputDecoration(
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: kColorWrongField, width: 2.0),
                                  ),
                                  errorStyle: TextStyle(
                                    fontSize: 0.1.sp,
                                    color: kColorWrongField,
                                    backgroundColor: kColorDarkBlue,
                                  ),
                                  errorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: kColorWrongField, width: 2.0)),
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: kColorWhite, width: 0.5.w),
                                  ),
                                  contentPadding: EdgeInsets.only(
                                      left: 1.0.w, top: 1.2.h, bottom: 1.2.h),
                                ),
                                style: TextStyle(
                                    fontSize: 11.0.sp, color: kColorDarkBlue),
                                icon: Padding(
                                  padding: EdgeInsets.only(right: 3.3.w),
                                  child: Icon(
                                    Icons.keyboard_arrow_down,
                                    color: _mesEmpty
                                        ? kColorWrongField
                                        : kColorDarkBlue,
                                    size: 6.0.w,
                                  ),
                                ),
                                items: Util.getMeses(),
                                onChanged: onChangeDropdownItemMes,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Container(
                        width: 40.0.w,
                        decoration: BoxDecoration(
                          color: kColorWhite,
                        ),
                        child: DropdownButtonHideUnderline(
                          child: ButtonTheme(
                            alignedDropdown: true,
                            child: Container(
                              child: DropdownButtonFormField(
                                onSaved: (value) => _yearEmpty = false,
                                validator: (value) {
                                  if (value == null) {
                                    setState(() {
                                      _yearEmpty = true;
                                      FocusScope.of(context)
                                          .requestFocus(this.yearFocus);
                                    });
                                    return "";
                                  } else {
                                    _yearEmpty = false;
                                  }
                                  return null;
                                },
                                focusNode: this.yearFocus,
                                hint: Text(
                                  "*Año",
                                  style: TextStyle(
                                      fontSize: 11.0.sp, color: kColorDarkGray),
                                ),
                                isExpanded: true,
                                decoration: InputDecoration(
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: kColorWrongField, width: 2.0),
                                  ),
                                  errorStyle: TextStyle(
                                    fontSize: 0.1.sp,
                                    color: kColorWrongField,
                                    backgroundColor: kColorDarkBlue,
                                  ),
                                  errorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: kColorWrongField, width: 2.0)),
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: kColorWhite, width: 0.5.w),
                                  ),
                                  contentPadding: EdgeInsets.only(
                                      left: 1.0.w, top: 1.2.h, bottom: 1.2.h),
                                ),
                                style: TextStyle(
                                    fontSize: 11.0.sp, color: kColorDarkBlue),
                                icon: Padding(
                                  padding: EdgeInsets.only(right: 3.3.w),
                                  child: Icon(
                                    Icons.keyboard_arrow_down,
                                    color: _yearEmpty
                                        ? kColorWrongField
                                        : kColorDarkBlue,
                                    size: 6.0.w,
                                  ),
                                ),
                                items: Util.getAnios(),
                                onChanged: onChangeDropdownItemAnio,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Container(
                          margin: EdgeInsets.only(top: 2.0.h),
                          width: 70.0.w,
                          child: TextFormField(
                            keyboardType: TextInputType.number,
                            onSaved: (value) {
                              _cvv = value!;
                              _cvvEmpty = false;
                            },
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                setState(() {
                                  _cvvEmpty = true;
                                  FocusScope.of(context)
                                      .requestFocus(this.cvvFocus);
                                });
                                return "CVV obligatorio";
                              } else {
                                setState(() => _cvvEmpty = false);
                              }
                              return null;
                            },
                            focusNode: this.cvvFocus,
                            textInputAction: TextInputAction.next,
                            inputFormatters: [
                              LengthLimitingTextInputFormatter(4),
                              FilteringTextInputFormatter.digitsOnly
                            ],
                            onEditingComplete: () =>
                                requestFocus(context, codigoPostalFocus!),
                            decoration: InputDecoration(
                                focusedErrorBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                      color: kColorWrongField, width: 2.0),
                                ),
                                errorStyle: TextStyle(
                                  fontSize: 10.0.sp,
                                  color: kColorWrongField,
                                ),
                                errorBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: kColorWrongField, width: 2.0)),
                                fillColor: kColorWhite,
                                filled: true,
                                contentPadding: EdgeInsets.only(
                                    left: 3.0.w, top: 1.0.h, bottom: 1.0.h),
                                hintText: "*CVV",
                                hintStyle: TextStyle(
                                  fontSize: 11.0.sp,
                                  color: kColorDarkGray,
                                ),
                                suffixIcon: Padding(
                                  padding: EdgeInsets.only(right: 3.3.w),
                                  child: Icon(
                                    Icons.credit_card,
                                    color: _cvvEmpty
                                        ? kColorWrongField
                                        : kColorDarkBlue,
                                    size: 6.0.w,
                                  ),
                                )),
                            obscureText: true,
                          ),
                        ),
                        Container(
                            width: 15.0.w,
                            child: IconButton(
                              icon: Icon(Icons.help,
                                  size: 4.5.h, color: kColorDarkGray),
                              onPressed: () => _helpCVV(context),
                            ))
                      ]),
                  Container(
                      child: TextFormField(
                        enabled: !_loading,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            setState(() {
                              _codigoPostalEmpty = true;
                              FocusScope.of(context)
                                  .requestFocus(this.codigoPostalFocus);
                            });
                            return "Código postal obligatorio";
                          } else {
                            setState(() {
                              _codigoPostalEmpty = false;
                            });
                          }
                          return null;
                        },
                        onSaved: (value) {
                          _codigoPostalEmpty = false;
                          _formCodigoPostal = value!;
                        },
                        focusNode: this.codigoPostalFocus,
                        textInputAction: TextInputAction.next,
                        inputFormatters: [
                          LengthLimitingTextInputFormatter(5),
                          FilteringTextInputFormatter.digitsOnly
                        ],
                        style: TextStyle(fontSize: 11.0.sp),
                        decoration: InputDecoration(
                            focusedErrorBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                  color: kColorWrongField, width: 2.0),
                            ),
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
                            hintText: "*Código Postal",
                            hintStyle: TextStyle(
                              fontSize: 11.0.sp,
                              color: kColorDarkGray,
                            ),
                            suffixIcon: Padding(
                                padding:
                                    EdgeInsets.only(right: 3.3.w, top: 0.5.h),
                                child: FaIcon(FontAwesomeIcons.mapMarkedAlt,
                                    color: _codigoPostalEmpty
                                        ? kColorWrongField
                                        : kColorDarkBlue,
                                    size: 6.0.w))),
                      ),
                      margin: EdgeInsets.only(top: 2.0.h))
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  onChangeDropdownItemMes(String? selectedMes) {
    setState(() {
      _selectedMes = selectedMes!;
      _mesEmpty = false;
    });
  }

  onChangeDropdownItemAnio(String? selectedAnio) {
    setState(() {
      _selectedAnio = selectedAnio!;
      _yearEmpty = false;
    });
  }

  void _helpCVV(BuildContext context) {
    showHelpCVV(context);
  }

  static Future<void> showHelpCVV(BuildContext context) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            "¿Qué  es el CVV?",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14.0.sp, fontWeight: FontWeight.bold),
          ),
          content: SingleChildScrollView(
              child: Column(
            children: [
              Text(
                "CVV o CVC es un código de 3 o 4 números situado en el reverso de la tarjeta.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 11.0.sp),
              ),
              Container(
                height: 15.0.h,
                width: 80.0.w,
                margin: EdgeInsets.only(top: 1.0.h),
                decoration: BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage("assets/images/CVVhelp.png"))),
              )
            ],
          )),
          actions: <Widget>[
            TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(
                  "Aceptar",
                  style: TextStyle(fontSize: 12.0.sp),
                )),
          ],
        );
      },
    );
  }

  void requestFocus(BuildContext context, FocusNode focusNode) {
    FocusScope.of(context).requestFocus(focusNode);
  }

  Future<void> _saveCuenta(BuildContext context) async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState?.save();
      //Bd 1 clabe, 2 tipo tarjeta
      setState(() => _loading = true);
      String? token = await Util.storage.read(key: "token");
      //String strC = await Util.storage.read(key: "cliente");
      //Cliente cliente = Cliente.fromJson(jsonDecode(strC));

      //String pangeaSession = await Pangea.createSession(cliente.idPangea) ?? "";
      //print("pangeaSession: " + pangeaSession);

      setState(() => _loading = false);
      Util.showAlertDialog(context, "Registro fallido", "");
    }
  }
}
