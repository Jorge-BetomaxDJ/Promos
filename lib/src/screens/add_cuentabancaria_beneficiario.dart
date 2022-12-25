import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:promos/src/components/entities/beneficiario.dart';
import 'package:promos/src/components/enums.dart';
import 'package:promos/src/components/requests/cuenta_bancaria_request.dart';
import 'package:promos/src/components/responses/response_generic.dart';
import 'package:promos/src/components/services/catalogos_service.dart';
import 'package:promos/src/components/services/cuenta_bancaria_service.dart';
import 'package:promos/src/components/uppercase_custom.dart';
import 'package:promos/src/components/util.dart';
import 'package:promos/src/screens/models/button_green_model.dart';

import 'package:sizer/sizer.dart';
import '../constants.dart';
import 'confirmation_screen.dart';
import 'footer.dart';
import 'models/appBarModel.dart';
import 'models/container_main_model.dart';

class AddCuentaBancariaBeneficiario extends StatefulWidget {
  final Beneficiario beneficiario;
  final from;

  AddCuentaBancariaBeneficiario(this.beneficiario, this.from);

  @override
  _AddCuentaBancariaBeneficiarioState createState() =>
      _AddCuentaBancariaBeneficiarioState(this.beneficiario, this.from);
}

class _AddCuentaBancariaBeneficiarioState
    extends State<AddCuentaBancariaBeneficiario> {
  _AddCuentaBancariaBeneficiarioState(this.beneficiario, this.from);

  late Beneficiario beneficiario;
  late List<Object> _socios;
  late List<DropdownMenuItem<Object>> _dropdownSocios;
  late Object _selectedSocio;
  late CuentaBancariaRequest cuentaBancariaRequest;
  late bool _loading;
  var onPressedGuardar;
  late bool addSuccess;

  late String _formCuenta;
  late String _formTitular;

  late GlobalKey<FormState> _formKey;
  late int _tipoCuenta;
  late CatalogosService _catalogosService;
  var from;

  late bool _socioEmpty;
  late bool _clabeEmpty;
  late bool _aliasEmpty;

  late String? _formAlias;

  FocusNode? aliasFocus;
  FocusNode? numTarjetaFocus;
  FocusNode? titularFocus;
  FocusNode? cuentaBanco;

  final tarjetaFormat = RegExp(
      r'^(?:4[0-9]{12}(?:[0-9]{3})?|[25][1-7][0-9]{14}|6(?:011|5[0-9][0-9])[0-9]{12}|3[47][0-9]{13}|3(?:0[0-5]|[68][0-9])[0-9]{11}|(?:2131|1800|35\d{3})\d{11})$');

  @override
  void initState() {
    _catalogosService = new CatalogosService();
    _socios = [];
    this._fetchSocios();
    addSuccess = false;

    _tipoCuenta = 0;
    _formKey = GlobalKey<FormState>();
    _loading = false;

    _socioEmpty = false;
    _clabeEmpty = false;
    _aliasEmpty = false;

    aliasFocus = new FocusNode();
    numTarjetaFocus = new FocusNode();
    titularFocus = new FocusNode();
    cuentaBanco = new FocusNode();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    _dropdownSocios = buildDropdownMenuItemsSocios(_socios);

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
            title: "CONTACTOS",
            description: "Administra tus contactos",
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
      case RegistrarCuentaBeneficiario.flujoCrearContacto:
        return ConfirmationScreen(
            titleScreen: "Alta de cuenta bancaria",
            titleBodyScreen:
                "Registra aquí los datos de la cuenta nueva para ${beneficiario.nombre}",
            bodyTitleInformation: "Cuenta bancaria registrada exitosamente.",
            bodyInformation: "¿Qué desea hacer?",
            onPressedFirstButton: () {
              Navigator.of(context).popAndPushNamed("/home");
            },
            textFirstButton: "IR AL MENÚ PRINCIPAL",
            iconFirstButton: Icons.home,
            onPressedSecondButton: () {
              Navigator.of(context).popAndPushNamed("/adminBeneficiarios");
            },
            textSecondButton: "VOLVER A SECCIÓN DE CONTACTOS",
            iconSecondButton: Icons.group);
      case RegistrarCuentaBeneficiario.flujoEditarContacto:
        return ConfirmationScreen(
            titleScreen: "Alta de cuenta bancaria",
            titleBodyScreen:
                "Registra aquí los datos de la cuenta nueva para ${beneficiario.nombre}",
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
            textSecondButton: "SEGUIR CUENTAS DE ${beneficiario.nombre}",
            iconSecondButton: Icons.payment);
      case RegistrarCuentaBeneficiario.flujoEnvio:
        return ConfirmationScreen(
            titleScreen: "Alta de cuenta bancaria",
            titleBodyScreen:
                "Registra aquí los datos de la cuenta nueva para ${beneficiario.nombre}",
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
      // case RegistrarBeneficiario.flujoEnvio:
      //   return ConfirmationScreen(
      //       titleScreen: "Alta de cuenta bancaria",
      //       titleBodyScreen: "Registra aquí los datos de la cuenta nueva para ${beneficiario.nombre}",
      //       bodyTitleInformation: "Cuenta bancaria registrada exitosamente",
      //       bodyInformation: "¿Qué desea hacer?",
      //       onPressedFirstButton: () {
      //         Navigator.of(context).popAndPushNamed("/home");
      //       },
      //       textFirstButton: "IR AL MENÚ PRINCIPAL",
      //       iconFirstButton: Icons.home,
      //       onPressedSecondButton: () {
      //         Navigator.of(context).pop();
      //       },
      //       textSecondButton: "SEGUIR CUENTAS DE ${beneficiario.nombre}",
      //       iconSecondButton: Icons.payment);
    }
    return null;
  }

  Widget _getBody(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: <Widget>[
          ContainerMainModel(
              titleScreen: "Alta de cuenta bancaria",
              titleBodyScreen:
                  "Registra aquí los datos de la cuenta nueva para ${beneficiario.nombre}"),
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
              textButton: _loading ? "GUARDANDO..." : "ALTA DE CUENTA",
              onPressedButton: onPressedGuardar,
              loading: _loading),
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
                        return "Alias requerido";
                      } else {
                        setState(() {
                          _aliasEmpty = false;
                        });
                      }
                    },
                    focusNode: this.aliasFocus,
                    inputFormatters: [
                      UpperCaseTextFormater(),
                      LengthLimitingTextInputFormatter(20),
                      FilteringTextInputFormatter.allow(
                          RegExp(r"[a-zA-Z0-9]+|\s"))
                    ],
                    style: TextStyle(fontSize: 11.0.sp),
                    decoration: InputDecoration(
                        focusedErrorBorder: OutlineInputBorder(
                          borderSide:
                              BorderSide(color: kColorWrongField, width: 2.0),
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
              Container(
                  decoration: BoxDecoration(
                    color: kColorWhite,
                  ),
                  child: DropdownButtonHideUnderline(
                    child: ButtonTheme(
                      alignedDropdown: true,
                      child: Container(
                        child: DropdownButtonFormField(
                          onSaved: (value) => _socioEmpty = false,
                          validator: (value) {
                            if (value == null) {
                              setState(() {
                                _socioEmpty = true;
                              });
                              return "";
                            } else {
                              setState(() {
                                _socioEmpty = false;
                              });
                            }
                            return null;
                          },
                          hint: Text(
                            "*Tipo de Cuenta",
                            style: TextStyle(
                                fontSize: 11.0.sp, color: kColorDarkGray),
                          ),
                          isExpanded: true,
                          decoration: InputDecoration(
                              errorStyle: TextStyle(
                                fontSize: 0.1.sp,
                                color: kColorWrongField,
                              ),
                              errorBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                      color: kColorWrongField, width: 2.0)),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                    color: kColorWhite, width: 0.5.w),
                              ),
                              contentPadding: EdgeInsets.only(
                                  left: 1.0.w, top: 1.2.h, bottom: 1.2.h)),
                          style: TextStyle(
                              fontSize: 11.0.sp, color: kColorDarkBlue),
                          icon: Padding(
                            padding: EdgeInsets.only(right: 3.3.w),
                            child: Icon(
                              Icons.keyboard_arrow_down,
                              color: _socioEmpty
                                  ? kColorWrongField
                                  : kColorDarkBlue,
                              size: 6.0.w,
                            ),
                          ),
                          items: _dropdownSocios,
                          onChanged: onChangeDropdownItemSocio,
                        ),
                      ),
                    ),
                  ),
                  margin: EdgeInsets.only(bottom: 2.0.h)),
              Column(
                children: <Widget>[
                  Container(
                    child: TextFormField(
                      keyboardType: TextInputType.number,
                      onSaved: (value) {
                        _formCuenta = value!;
                        _clabeEmpty = false;
                      },
                      // ignore: missing_return
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          setState(() {
                            _clabeEmpty = true;
                            FocusScope.of(context)
                                .requestFocus(this.cuentaBanco);
                          });
                          return "Numero de cuenta requerido";
                        }
                        // if (value.length != 18) {
                        //   setState(() {
                        //     _clabeEmpty = true;
                        //   });
                        //   return "Cuenta de banco incorrecta";
                        // }
                      },
                      focusNode: this.cuentaBanco,
                      inputFormatters: [
                        LengthLimitingTextInputFormatter(18),
                        FilteringTextInputFormatter.digitsOnly
                      ],
                      style: TextStyle(fontSize: 11.0.sp),
                      decoration: InputDecoration(
                          focusedErrorBorder: OutlineInputBorder(
                            borderSide:
                                BorderSide(color: kColorWrongField, width: 2.0),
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
                          hintText: "*No. de cuenta",
                          hintStyle: TextStyle(
                            fontSize: 11.0.sp,
                            color: kColorDarkGray,
                          ),
                          suffixIcon: Padding(
                            padding: EdgeInsets.only(right: 3.3.w),
                            child: Icon(
                              Icons.credit_card,
                              color: _clabeEmpty
                                  ? kColorWrongField
                                  : kColorDarkBlue,
                              size: 6.0.w,
                            ),
                          )),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  void _fetchSocios() {
    _catalogosService.getSociosEntrega("MX").then((value) {
      if (value != null) {
        setState(() => _socios = value);
      }
    });
  }

  onChangeDropdownItemSocio(Object? selectedSocio) {
    setState(() {
      _selectedSocio = selectedSocio!;
      _socioEmpty = false;
    });
  }

  List<DropdownMenuItem<Object>> buildDropdownMenuItemsSocios(List socios) {
    List<DropdownMenuItem<Object>> items = [];

    return items;
  }

  // void _changeTipoCuenta(int index) {
  //   setState(() => _tipoCuenta = index);
  // }

  Future<void> _saveCuenta(BuildContext context) async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState?.save();
      //Bd 1 clabe, 2 tipo tarjeta
      setState(() => _loading = true);
      if (_tipoCuenta == 0) {
        cuentaBancariaRequest = new CuentaBancariaRequest(_formCuenta, null,
            null, null, _formTitular, beneficiario, _formAlias!, null, null);
      } else if (_tipoCuenta == 1) {
        cuentaBancariaRequest = new CuentaBancariaRequest(_formCuenta, null,
            null, null, null, beneficiario, _formAlias!, null, null);
      }
      //print(cuentaBancariaRequest.toString());
      String? token = await Util.storage.read(key: "token");
      CuentaBancariaService cuentaBancariaService = new CuentaBancariaService();
      ResponseGeneric? response = await cuentaBancariaService
          .createToBeneficiario(cuentaBancariaRequest, token!);
      if (response != null) {
        if (response.status == "true") {
          setState(() {
            _loading = false;
            addSuccess = true;
          });
        } else {
          setState(() => _loading = false);
          //print(response.message);
          Util.showAlertDialog(context, "Registro fallido", response.message);
        }
      } else {
        setState(() => _loading = false);
        Util.showServiceNotAvailable(context);
      }
    }
  }

  void requestFocus(BuildContext context, FocusNode focusNode) {
    FocusScope.of(context).requestFocus(focusNode);
  }
}
