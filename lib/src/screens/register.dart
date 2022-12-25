import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:promos/src/components/entities/cliente_register.dart';
import 'package:promos/src/components/entities/entidad_federativa.dart';
import 'package:promos/src/components/entities/ocupacion.dart';
import 'package:promos/src/components/entities/organizacion.dart';
import 'package:promos/src/components/responses/response_generic.dart';
import 'package:promos/src/components/services/catalogos_service.dart';
import 'package:promos/src/components/services/register_service.dart';
import 'package:promos/src/components/uppercase_custom.dart';
import 'package:promos/src/components/util.dart';
import 'package:promos/src/components/verifyCode_arguments.dart';
import 'package:promos/src/screens/models/button_green_model.dart';
import 'package:sizer/sizer.dart';
import 'package:intl/intl.dart';

import '../constants.dart';
import 'footer.dart';

class RegisterPage extends StatefulWidget {
  @override
  RegisterPageState createState() => RegisterPageState();
}

class RegisterPageState extends State<RegisterPage> {
  late TextEditingController _confirmPass;
  late TextEditingController _pass;
  late GlobalKey<FormState> _formKey;
  late TextEditingController _nacimientoController;
  var selectedDate;
  late bool _obscurePass;
  late bool _obscureConfirmPass;
  late bool _loading;
  var onPressedRegistrar;
  late List<DropdownMenuItem<Ocupacion>> _dropdownOcupacion;
  late List<DropdownMenuItem<EntidadFederativa>> _dropdownEntidad;
  late List<Organizacion?> _organizacion;
  late List<Ocupacion?> _ocupaciones;
  late List<EntidadFederativa?> _entidades;
  late CatalogosService _catalogosService;
  late Organizacion _selectedOrganizacion;
  late Ocupacion _selectedOcupacion;
  late EntidadFederativa _selectedEntidad;
  late String _selectedGenero;

  late FocusNode nombreFocus;
  late FocusNode apPaternoFocus;
  late FocusNode apMaternoFocus;
  late FocusNode telefonoFocus;
  late FocusNode passwordFocus;
  late FocusNode passwordConfirnmFocus;
  late FocusNode fechaNacimientoFocus;
  late FocusNode entidadFocus;
  late FocusNode ocupacionFocus;
  late FocusNode emailFocus;
  late FocusNode codePhoneFocus;
  late FocusNode organizacionFocus;
  late FocusNode generoFocus;
  late FocusNode ciudadFocus;
  late FocusNode direccionFocus;
  late FocusNode codigoPostalFocus;

  late bool _nameEmpty;
  late bool _lastNameEmpty;
  late bool _phoneEmpty;
  late bool _pasEmpty;
  late bool _confirmPassEmpty;
  late bool _organizationEmpty;
  late bool _dateEmpty;
  late bool _estadoEmpty;
  late bool _jobEmpty;
  late bool _genEmpty;
  late bool _mailEmpty;
  late bool _phoneCode;
  late bool _ciudadEmpty;
  late bool _codigoPostalEmpty;
  late bool _direccionEmpty;

  final dateFormat =
      RegExp(r'([12]\d{3}-(0[1-9]|1[0-2])-(0[1-9]|[12]\d|3[01]))');

  @override
  void initState() {
    super.initState();
    _confirmPass = TextEditingController();
    _pass = TextEditingController();
    _nacimientoController = TextEditingController();
    _formKey = GlobalKey<FormState>();
    selectedDate = DateTime.now();
    _obscurePass = true;
    _obscureConfirmPass = true;
    _loading = false;
    _organizacion = [];
    _ocupaciones = [];
    _entidades = [];
    _catalogosService = new CatalogosService();
    this._fetchOrganizaciones();
    this._fetchOcupaciones();
    this._fetchEntidades();
    apPaternoFocus = new FocusNode();
    telefonoFocus = new FocusNode();
    apMaternoFocus = new FocusNode();
    nombreFocus = new FocusNode();
    passwordFocus = new FocusNode();
    passwordConfirnmFocus = new FocusNode();
    fechaNacimientoFocus = new FocusNode();
    entidadFocus = new FocusNode();
    ocupacionFocus = new FocusNode();
    emailFocus = new FocusNode();
    codePhoneFocus = new FocusNode();
    organizacionFocus = new FocusNode();
    generoFocus = new FocusNode();
    ciudadFocus = new FocusNode();
    direccionFocus = new FocusNode();
    codigoPostalFocus = new FocusNode();

    _nameEmpty = false;
    _lastNameEmpty = false;
    _phoneEmpty = false;
    _pasEmpty = false;
    _confirmPassEmpty = false;
    _organizationEmpty = false;
    _dateEmpty = false;
    _estadoEmpty = false;
    _jobEmpty = false;
    _genEmpty = false;
    _mailEmpty = false;
    _phoneCode = false;
    _ciudadEmpty = false;
    _direccionEmpty = false;
    _codigoPostalEmpty = false;
  }

  ClienteRegister clienteRegister = new ClienteRegister();
  @override
  Widget build(BuildContext context) {
    _dropdownOcupacion = buildDropdownMenuItemsOcupacion(_ocupaciones);
    _dropdownEntidad = buildDropdownMenuItemsEntidad(_entidades);
    if (!_loading) {
      onPressedRegistrar = () => _registrarCliente(context);
    } else {
      onPressedRegistrar = null;
    }
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Container(decoration: kColorBodyScreen),
        Scaffold(
          backgroundColor: Colors.transparent,
          body: GestureDetector(
            onTap: () {
              final FocusScopeNode focus = FocusScope.of(context);
              if (!focus.hasPrimaryFocus && focus.hasFocus) {
                FocusManager.instance.primaryFocus?.unfocus();
              }
            },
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
                  "Registro",
                  style: TextStyle(
                      fontSize: 18.0.sp,
                      color: Color(0xff222b45),
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          Container(
            height: 70.0.h,
            child: Column(
              children: <Widget>[
                Expanded(
                  child: _getForm(context),
                ),
              ],
            ),
          ),
          ButtonGreenModel(
              textButton: _loading ? "REGISTRANDO..." : "REGISTRAR",
              onPressedButton: onPressedRegistrar,
              loading: _loading),
        ],
      ),
    );
  }

  Widget _getForm(BuildContext context) {
    return SingleChildScrollView(
      child: Form(
        key: _formKey,
        child: Container(
          margin: EdgeInsets.only(top: 1.0.h, left: 6.6.w, right: 6.6.w),
          child: Column(
            children: <Widget>[
              Container(
                margin: EdgeInsets.only(top: 1.0.h, bottom: 1.0.h),
                child: Text(
                  "Datos personales",
                  style: TextStyle(
                      fontSize: 14.0.sp,
                      color: kColorWhite,
                      fontWeight: FontWeight.bold),
                ),
              ),
              Container(
                  child: TextFormField(
                    enabled: !_loading,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        setState(() {
                          _nameEmpty = true;
                          FocusScope.of(context).requestFocus(this.nombreFocus);
                        });
                        return "Nombre obligatorio";
                      } else {
                        setState(() {
                          _nameEmpty = false;
                        });
                      }
                      return null;
                    },
                    onSaved: (value) {
                      _nameEmpty = false;
                      clienteRegister.nombre = value!.trim().toUpperCase();
                    },
                    focusNode: this.nombreFocus,
                    onEditingComplete: () =>
                        requestFocus(context, apPaternoFocus),
                    textInputAction: TextInputAction.next,
                    inputFormatters: [
                      UpperCaseTextFormater(),
                      LengthLimitingTextInputFormatter(50),
                      FilteringTextInputFormatter.allow(RegExp(r"[a-zA-Z]+|\s"))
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
                        hintText: "*Nombre",
                        hintStyle: TextStyle(
                          fontSize: 11.0.sp,
                          color: kColorDarkGray,
                        ),
                        suffixIcon: Padding(
                            padding: EdgeInsets.only(right: 3.3.w),
                            child: Icon(
                              Icons.person,
                              color: _nameEmpty
                                  ? kColorWrongField
                                  : kColorDarkBlue,
                              size: 6.0.w,
                            ))),
                  ),
                  margin: EdgeInsets.only(bottom: 2.0.h)),
              Container(
                  child: TextFormField(
                    enabled: !_loading,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        setState(() {
                          _lastNameEmpty = true;
                          FocusScope.of(context)
                              .requestFocus(this.apPaternoFocus);
                        });
                        return "Apelido paterno obligatorio";
                      } else {
                        setState(() {
                          _lastNameEmpty = false;
                        });
                      }
                      return null;
                    },
                    onSaved: (value) {
                      _lastNameEmpty = false;
                      clienteRegister.apPaterno = value!.trim().toUpperCase();
                    },
                    focusNode: this.apPaternoFocus,
                    onEditingComplete: () =>
                        requestFocus(context, apMaternoFocus),
                    textInputAction: TextInputAction.next,
                    inputFormatters: [
                      UpperCaseTextFormater(),
                      LengthLimitingTextInputFormatter(30),
                      FilteringTextInputFormatter.allow(RegExp(r"[a-zA-Z]+|\s"))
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
                        hintText: "*Apellido Paterno",
                        hintStyle: TextStyle(
                          fontSize: 11.0.sp,
                          color: kColorDarkGray,
                        ),
                        suffixIcon: Padding(
                            padding: EdgeInsets.only(right: 3.3.w),
                            child: Icon(
                              Icons.person,
                              color: _lastNameEmpty
                                  ? kColorWrongField
                                  : kColorDarkBlue,
                              size: 6.0.w,
                            ))),
                  ),
                  margin: EdgeInsets.only(bottom: 2.0.h)),
              Container(
                  child: TextFormField(
                    enabled: !_loading,
                    onSaved: (value) =>
                        clienteRegister.apMaterno = value!.trim().toUpperCase(),
                    focusNode: this.apMaternoFocus,
                    onEditingComplete: () =>
                        requestFocus(context, codePhoneFocus),
                    textInputAction: TextInputAction.next,
                    inputFormatters: [
                      UpperCaseTextFormater(),
                      LengthLimitingTextInputFormatter(30),
                      FilteringTextInputFormatter.allow(RegExp(r"[a-zA-Z]+|\s"))
                    ],
                    style: TextStyle(fontSize: 11.0.sp),
                    decoration: InputDecoration(
                        contentPadding: EdgeInsets.only(
                            left: 3.0.w, top: 1.0.h, bottom: 1.0.h),
                        fillColor: kColorWhite,
                        filled: true,
                        hintText: "Apellido Materno",
                        hintStyle: TextStyle(
                          fontSize: 11.0.sp,
                          color: kColorDarkGray,
                        ),
                        suffixIcon: Padding(
                            padding: EdgeInsets.only(right: 3.3.w),
                            child: Icon(
                              Icons.person,
                              color: kColorDarkBlue,
                              size: 6.0.w,
                            ))),
                  ),
                  margin: EdgeInsets.only(bottom: 2.0.h)),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Container(
                    width: 30.0.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(2.0.sp)),
                      color: kColorWhite,
                    ),
                    child: DropdownButtonHideUnderline(
                      child: ButtonTheme(
                        alignedDropdown: true,
                        child: Container(
                          child: DropdownButtonFormField(
                            validator: (value) {
                              if (value == null) {
                                setState(() {
                                  _phoneCode = true;
                                  FocusScope.of(context)
                                      .requestFocus(this.codePhoneFocus);
                                });
                                return "";
                              } else {
                                setState(() {
                                  _phoneCode = false;
                                });
                              }
                              return null;
                            },
                            onSaved: (value) {
                              _phoneCode = false;
                              clienteRegister.codigoPais = int.parse(value!);
                            },
                            hint: Text(
                              "*Código",
                              style: TextStyle(
                                  fontSize: 11.0.sp, color: kColorDarkGray),
                            ),
                            focusNode: this.codePhoneFocus,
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
                                  color: kColorWhite,
                                ),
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
                                color: _phoneCode
                                    ? kColorWrongField
                                    : kColorDarkBlue,
                                size: 6.0.w,
                              ),
                            ),
                            items: Util.getCodigos(),
                            onChanged: onChangeDropdownItemCode,
                          ),
                        ),
                      ),
                    ),
                    margin: EdgeInsets.only(bottom: 2.0.h),
                  ),
                  Container(
                    width: 55.0.w,
                    child: TextFormField(
                      enabled: !_loading,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          setState(() {
                            _phoneEmpty = true;
                            FocusScope.of(context)
                                .requestFocus(this.telefonoFocus);
                          });
                          return "Celular obligatorio";
                        } else {
                          setState(() {
                            _phoneEmpty = false;
                          });
                        }
                        return null;
                      },
                      onSaved: (value) {
                        _phoneEmpty = false;
                        clienteRegister.telefono = int.parse(value!.trim());
                      },
                      focusNode: this.telefonoFocus,
                      onEditingComplete: () =>
                          requestFocus(context, passwordFocus),
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        LengthLimitingTextInputFormatter(10),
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
                          contentPadding: EdgeInsets.only(
                              left: 3.0.w, top: 1.0.h, bottom: 1.0.h),
                          fillColor: kColorWhite,
                          filled: true,
                          hintText: "*Celular",
                          hintStyle: TextStyle(
                            fontSize: 11.0.sp,
                            color: kColorDarkGray,
                          ),
                          suffixIcon: Padding(
                              padding: EdgeInsets.only(right: 3.3.w),
                              child: Icon(
                                Icons.smartphone,
                                color: _phoneEmpty
                                    ? kColorWrongField
                                    : kColorDarkBlue,
                                size: 6.0.w,
                              ))),
                    ),
                    margin: EdgeInsets.only(bottom: 2.0.h),
                  ),
                ],
              ),
              Container(
                  child: TextFormField(
                    enabled: !_loading,
                    controller: _pass,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        setState(() {
                          _pasEmpty = true;
                          FocusScope.of(context)
                              .requestFocus(this.passwordFocus);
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
                        hintText: "*Contraseña",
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
                          FocusScope.of(context)
                              .requestFocus(this.passwordConfirnmFocus);
                        });
                        return "Contraseña obligatoria";
                      }
                      if (value != _pass.text) {
                        setState(() {
                          _confirmPassEmpty = false;
                        });
                        return "La contraseña no coincide";
                      }
                    },
                    onSaved: (value) {
                      _confirmPassEmpty = false;
                      clienteRegister.password = value!.trim();
                    },
                    focusNode: this.passwordConfirnmFocus,
                    onEditingComplete: () =>
                        requestFocus(context, organizacionFocus),
                    textInputAction: TextInputAction.next,
                    inputFormatters: [
                      LengthLimitingTextInputFormatter(30),
                      FilteringTextInputFormatter.deny(RegExp(r"\s"))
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
                        hintText: "*Confirmar Contraseña",
                        hintStyle: TextStyle(
                          fontSize: 11.0.sp,
                          color: kColorDarkGray,
                        ),
                        suffixIcon: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          mainAxisSize: MainAxisSize.min,
                          children: [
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
                                      : kColorDarkBlue),
                            ),
                            Padding(
                                padding: EdgeInsets.only(right: 3.3.w),
                                child: Icon(Icons.lock,
                                    color: _confirmPassEmpty
                                        ? kColorWrongField
                                        : kColorDarkBlue,
                                    size: 6.0.w)),
                          ],
                        )),
                    obscureText: _obscureConfirmPass,
                    autocorrect: false,
                    enableSuggestions: false,
                  ),
                  margin: EdgeInsets.only(bottom: 2.0.h)),
              Container(
                child: TextFormField(
                  enabled: !_loading,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      setState(() {
                        _organizationEmpty = true;
                        FocusScope.of(context)
                            .requestFocus(this.organizacionFocus);
                      });
                      return "Organización obligatoria";
                    } else {
                      if (!_findOrganizacion(value)) {
                        setState(() {
                          _organizationEmpty = true;
                          FocusScope.of(context)
                              .requestFocus(this.organizacionFocus);
                        });
                        return "Clave de organización incorrecta";
                      }
                    }
                    return null;
                  },
                  focusNode: this.organizacionFocus,
                  onEditingComplete: () =>
                      requestFocus(context, fechaNacimientoFocus),
                  textInputAction: TextInputAction.next,
                  // keyboardType: TextInputType.number,
                  inputFormatters: [
                    UpperCaseTextFormater(),
                    LengthLimitingTextInputFormatter(3),
                    FilteringTextInputFormatter.deny(RegExp(r"\s"))
                    // FilteringTextInputFormatter.digitsOnly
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
                          borderSide:
                              BorderSide(color: kColorWrongField, width: 2.0)),
                      contentPadding: EdgeInsets.only(
                          left: 3.0.w, top: 1.0.h, bottom: 1.0.h),
                      fillColor: kColorWhite,
                      filled: true,
                      hintText: "*Clave de la organización",
                      hintStyle: TextStyle(
                        fontSize: 11.0.sp,
                        color: kColorDarkGray,
                      ),
                      suffixIcon: Padding(
                          padding: EdgeInsets.only(right: 3.3.w),
                          child: Icon(
                            Icons.add_business,
                            color: _organizationEmpty
                                ? kColorWrongField
                                : kColorDarkBlue,
                            size: 6.0.w,
                          ))),
                ),
              ),
              Container(
                child: Text(
                  "Sin organización ingrese la clave 000",
                  style: TextStyle(fontSize: 8.0.sp, color: kColorDarkGray),
                ),
                margin: EdgeInsets.only(bottom: 2.0.h),
              ),
              Container(
                  child: TextFormField(
                    enabled: !_loading,
                    controller: _nacimientoController,
                    validator: (value) {
                      // ignore: missing_return
                      if (value!.isEmpty) {
                        setState(() {
                          _dateEmpty = true;
                          FocusScope.of(context)
                              .requestFocus(this.fechaNacimientoFocus);
                        });
                        return "Fecha de nacimiento obligatoria";
                      }
                      if (!dateFormat.hasMatch(value)) {
                        setState(() {
                          _dateEmpty = true;
                        });
                        return "Ingrese formato de fecha váido YYYY-MM-DD";
                      }
                      /*else {
                        setState(() {
                          _dateEmpty = false;
                        });
                      }*/
                      return null;
                    },
                    keyboardType: TextInputType.number,
                    maxLength: 10,
                    onSaved: (value) {
                      _dateEmpty = false;
                      clienteRegister.fecha_nacimiento = value!.trim();
                    },
                    focusNode: this.fechaNacimientoFocus,
                    onEditingComplete: () =>
                        requestFocus(context, ocupacionFocus),
                    textInputAction: TextInputAction.next,
                    style: TextStyle(fontSize: 11.0.sp),
                    decoration: InputDecoration(
                        counterText: "",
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
                        hintText: "*Fecha de nacimiento",
                        hintStyle: TextStyle(
                          fontSize: 11.0.sp,
                          color: kColorDarkGray,
                        ),
                        suffixIcon: Padding(
                            padding: EdgeInsets.only(right: 3.3.w),
                            child: Icon(Icons.calendar_today,
                                color: _dateEmpty
                                    ? kColorWrongField
                                    : kColorDarkBlue,
                                size: 6.0.w))),
                    onTap: () => _selectDate(context),
                  ),
                  margin: EdgeInsets.only(bottom: 2.0.h)),
              Container(
                decoration: BoxDecoration(color: kColorWhite),
                child: DropdownButtonHideUnderline(
                  child: ButtonTheme(
                    alignedDropdown: true,
                    child: Container(
                      child: DropdownButtonFormField(
                          onSaved: (value) => _jobEmpty = false,
                          validator: (value) {
                            if (value == null) {
                              setState(() {
                                _jobEmpty = true;
                                FocusScope.of(context)
                                    .requestFocus(this.ocupacionFocus);
                              });
                              return "";
                            } else {
                              setState(() {
                                _jobEmpty = false;
                              });
                            }
                            return null;
                          },
                          focusNode: this.ocupacionFocus,
                          hint: Text(
                            "*Ocupación",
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
                                  color: kColorWhite,
                                ),
                              ),
                              contentPadding: EdgeInsets.only(
                                  left: 1.0.w, top: 1.2.h, bottom: 1.2.h)),
                          style: TextStyle(
                              fontSize: 11.0.sp, color: kColorDarkBlue),
                          icon: Padding(
                              padding: EdgeInsets.only(right: 3.3.w),
                              child: Icon(Icons.keyboard_arrow_down,
                                  color: _jobEmpty
                                      ? kColorWrongField
                                      : kColorDarkBlue,
                                  size: 6.0.w)),
                          items: _dropdownOcupacion,
                          onChanged: onChangeDropdownItemOcupacion),
                    ),
                  ),
                ),
                margin: EdgeInsets.only(bottom: 2.0.h),
              ),
              Container(
                  child: TextFormField(
                    enabled: !_loading,
                    // ignore: missing_return
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        if (!EmailValidator.validate(value!)) {
                          setState(() {
                            _mailEmpty = true;
                            FocusScope.of(context)
                                .requestFocus(this.emailFocus);
                          });
                          return "Email inválido";
                        }
                      }
                    },
                    onSaved: (value) {
                      _mailEmpty = false;
                      clienteRegister.email =
                          (value!.isNotEmpty ? value.trim() : null)!;
                    },
                    onEditingComplete: () => requestFocus(context, generoFocus),
                    focusNode: this.emailFocus,
                    textInputAction: TextInputAction.next,
                    inputFormatters: [LengthLimitingTextInputFormatter(255)],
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
                        hintText: "Email",
                        hintStyle: TextStyle(
                          fontSize: 11.0.sp,
                          color: kColorDarkGray,
                        ),
                        suffixIcon: Padding(
                            padding: EdgeInsets.only(right: 3.3.w),
                            child: Icon(Icons.email,
                                color: _mailEmpty
                                    ? kColorWrongField
                                    : kColorDarkBlue,
                                size: 6.0.w))),
                    keyboardType: TextInputType.emailAddress,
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
                          onSaved: (value) {
                            _genEmpty = false;
                          },
                          validator: (value) {
                            if (value == null) {
                              setState(() {
                                _genEmpty = true;
                              });
                              return "";
                            } else {
                              setState(() {
                                _genEmpty = false;
                              });
                            }
                            return null;
                          },
                          hint: Text(
                            "*Género",
                            style: TextStyle(
                                fontSize: 11.0.sp, color: kColorDarkGray),
                          ),
                          isExpanded: true,
                          decoration: InputDecoration(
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
                                color: kColorWhite,
                              ),
                            ),
                            contentPadding: EdgeInsets.only(
                                left: 1.0.w, top: 1.2.h, bottom: 1.2.h),
                          ),
                          style: TextStyle(
                              fontSize: 11.0.sp, color: kColorDarkBlue),
                          icon: Padding(
                            padding: EdgeInsets.only(right: 3.3.w),
                            child: Icon(
                              Icons.group,
                              color:
                                  _genEmpty ? kColorWrongField : kColorDarkBlue,
                              size: 6.0.w,
                            ),
                          ),
                          items: Util.getGeneros(),
                          onChanged: onChangeDropdownItemGenero,
                        ),
                      ),
                    ),
                  ),
                  margin: EdgeInsets.only(bottom: 2.0.h)),
              Container(
                margin: EdgeInsets.only(bottom: 1.0.h),
                child: Text(
                  "Dirección",
                  style: TextStyle(
                      fontSize: 14.0.sp,
                      color: kColorWhite,
                      fontWeight: FontWeight.bold),
                ),
              ),
              Container(
                  child: TextFormField(
                    enabled: !_loading,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        setState(() {
                          _ciudadEmpty = true;
                          FocusScope.of(context).requestFocus(this.ciudadFocus);
                        });
                        return "Ciudad obligatoria";
                      } else {
                        setState(() {
                          _ciudadEmpty = false;
                        });
                      }
                      return null;
                    },
                    onSaved: (value) {
                      _ciudadEmpty = false;
                      clienteRegister.ciudad = value!.trim().toUpperCase();
                    },
                    focusNode: this.ciudadFocus,
                    onEditingComplete: () =>
                        requestFocus(context, direccionFocus),
                    textInputAction: TextInputAction.next,
                    inputFormatters: [
                      // UpperCaseTextFormater(),
                      LengthLimitingTextInputFormatter(100),
                      FilteringTextInputFormatter.allow(RegExp(r"[a-zA-Z]+|\s"))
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
                        hintText: "*Ciudad",
                        hintStyle: TextStyle(
                          fontSize: 11.0.sp,
                          color: kColorDarkGray,
                        ),
                        suffixIcon: Padding(
                            padding: EdgeInsets.only(right: 3.3.w, top: 0.5.h),
                            child: FaIcon(FontAwesomeIcons.mapMarkedAlt,
                                color: _ciudadEmpty
                                    ? kColorWrongField
                                    : kColorDarkBlue,
                                size: 6.0.w))),
                  ),
                  margin: EdgeInsets.only(bottom: 2.0.h)),
              Container(
                  child: TextFormField(
                    enabled: !_loading,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        setState(() {
                          _direccionEmpty = true;
                          FocusScope.of(context)
                              .requestFocus(this.direccionFocus);
                        });
                        return "Dirección obligatoria";
                      } else {
                        setState(() {
                          _direccionEmpty = false;
                        });
                      }
                      return null;
                    },
                    onSaved: (value) {
                      _direccionEmpty = false;
                      clienteRegister.direccion = value!.trim().toUpperCase();
                    },
                    focusNode: this.direccionFocus,
                    onEditingComplete: () =>
                        requestFocus(context, codigoPostalFocus),
                    textInputAction: TextInputAction.next,
                    inputFormatters: [
                      // UpperCaseTextFormater(),
                      LengthLimitingTextInputFormatter(100),
                      // FilteringTextInputFormatter.allow(RegExp(r"[a-zA-Z]+|\s"))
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
                        hintText: "*Dirección",
                        hintStyle: TextStyle(
                          fontSize: 11.0.sp,
                          color: kColorDarkGray,
                        ),
                        suffixIcon: Padding(
                            padding: EdgeInsets.only(right: 3.3.w, top: 0.5.h),
                            child: FaIcon(FontAwesomeIcons.mapMarkedAlt,
                                color: _direccionEmpty
                                    ? kColorWrongField
                                    : kColorDarkBlue,
                                size: 6.0.w))),
                  ),
                  margin: EdgeInsets.only(bottom: 2.0.h)),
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
                      clienteRegister.codigoPostal =
                          value!.trim().toUpperCase();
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
                        hintText: "*Código Postal",
                        hintStyle: TextStyle(
                          fontSize: 11.0.sp,
                          color: kColorDarkGray,
                        ),
                        suffixIcon: Padding(
                            padding: EdgeInsets.only(right: 3.3.w, top: 0.5.h),
                            child: FaIcon(FontAwesomeIcons.mapMarkedAlt,
                                color: _codigoPostalEmpty
                                    ? kColorWrongField
                                    : kColorDarkBlue,
                                size: 6.0.w))),
                  ),
                  margin: EdgeInsets.only(bottom: 2.0.h))
            ],
          ),
        ),
      ),
    );
  }

  onChangeDropdownItemGenero(String? selectedGenero) {
    setState(() => _selectedGenero = selectedGenero!);
  }

  _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      locale: const Locale("es", "ES"),
      initialDate: selectedDate, // Refer step 1
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      helpText: "Fecha de nacimiento",
      cancelText: "Cancelar",
      confirmText: "Aceptar",
      errorFormatText: 'Ingresa una fecha válida',
      errorInvalidText: 'Rango de fecha inválido',
      initialDatePickerMode: DatePickerMode.year,
      //initialDatePickerMode: DatePickerEntryMode.input,
      //initialEntryMode:
      //  DatePickerEntryMode.input, //mostrar solo fecha sin calendario
      selectableDayPredicate: _decideWhichDayToEnable,
      fieldLabelText: 'Ingresar Fecha:',
      fieldHintText: 'Año-Mes-Dia',
    );

    if (picked != null && picked != selectedDate)
      setState(() {
        selectedDate = picked;
        final DateFormat formatter = DateFormat("yyyy-MM-dd");
        _nacimientoController =
            TextEditingController(text: formatter.format(selectedDate));
      });
  }

  bool _decideWhichDayToEnable(DateTime day) {
    if (day.isBefore(DateTime.now())) {
      return true;
    }
    return false;
  }

  void _toggleConfirm() {
    setState(() {
      _obscureConfirmPass = !_obscureConfirmPass;
    });
  }

  void _toggle() {
    setState(() {
      _obscurePass = !_obscurePass;
    });
  }

  void _fetchOrganizaciones() {
    _catalogosService.getOrganizaciones().then((value) {
      if (value != null) {
        setState(() => _organizacion = value);
      }
    });
  }

  void _fetchOcupaciones() {
    _catalogosService.getOcupaciones().then((value) {
      if (value != null) {
        setState(() => _ocupaciones = value);
      }
    });
  }

  void _fetchEntidades() {
    _catalogosService.getEntidades("USA").then((value) {
      if (value != null) {
        setState(() => _entidades = value);
      }
    });
  }

  List<DropdownMenuItem<Ocupacion>> buildDropdownMenuItemsOcupacion(
      List ocupaciones) {
    List<DropdownMenuItem<Ocupacion>> items = [];
    for (Ocupacion ocupacion in ocupaciones) {
      items.add(
          DropdownMenuItem(value: ocupacion, child: Text(ocupacion.ocupacion)));
    }
    return items;
  }

  List<DropdownMenuItem<EntidadFederativa>> buildDropdownMenuItemsEntidad(
      List entidades) {
    List<DropdownMenuItem<EntidadFederativa>> items = [];
    for (EntidadFederativa entidad in entidades) {
      items.add(DropdownMenuItem(value: entidad, child: Text(entidad.nombre)));
    }
    return items;
  }

  onChangeDropdownItemOcupacion(Ocupacion? selectedOcupacion) {
    setState(() => _selectedOcupacion = selectedOcupacion!);
  }

  onChangeDropdownItemEntidad(EntidadFederativa selectedEntidad) {
    setState(() {
      _selectedEntidad = selectedEntidad;
      _estadoEmpty = false;
    });
  }

  bool _findOrganizacion(String value) {
    for (Organizacion? org in _organizacion) {
      if (org!.clave == value) {
        setState(() {
          _selectedOrganizacion = org;
          //print(_selectedOrganizacion.nombre);
          _organizationEmpty = false;
        });
        return true;
      }
    }
    return false;
  }

  Future<void> _registrarCliente(BuildContext context) async {
    if (_formKey.currentState!.validate() && _selectedEntidad != null) {
      _formKey.currentState?.save();
      switch (_selectedGenero) {
        case "Femenino":
          clienteRegister.genero = "F";
          break;
        case "Masculino":
          clienteRegister.genero = "M";
          break;
      }
      clienteRegister.ocupacion = _selectedOcupacion;
      clienteRegister.organizaciones = _selectedOrganizacion;
      clienteRegister.entidad = _selectedEntidad;
      setState(() => _loading = true);
      //print(clienteRegister.toString());
      //print(jsonEncode(clienteRegister));
      RegisterService registerService = new RegisterService();
      ResponseGeneric? response =
          await registerService.register(clienteRegister);
      if (response != null) {
        if (response.status == "true") {
          VerifyCodeArguments verifyCodeArguments =
              new VerifyCodeArguments(clienteRegister, null, 1);
          setState(() => _loading = false);
          Navigator.of(context)
              .pushNamed("/verifyCode", arguments: verifyCodeArguments);
        } else {
          setState(() => _loading = false);
          //print(response.message);
          Util.showAlertDialog(context, "Registro fallido", response.message);
        }
      } else {
        setState(() => _loading = false);
        Util.showServiceNotAvailable(context);
      }
    } else if (_selectedEntidad == null) {
      setState(() => _estadoEmpty = true);
    }
  }

  void requestFocus(BuildContext context, FocusNode focusNode) {
    FocusScope.of(context).requestFocus(focusNode);
  }

  onChangeDropdownItemCode(String? selectedCode) async {}
}
