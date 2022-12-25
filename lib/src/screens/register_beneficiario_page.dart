import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:promos/src/components/entities/beneficiario.dart';
import 'package:promos/src/components/entities/beneficiario_register.dart';
import 'package:promos/src/components/entities/entidad_federativa.dart';
import 'package:promos/src/components/entities/municipio.dart';
import 'package:promos/src/components/responses/response_generic.dart';
import 'package:promos/src/components/services/beneficiario_service.dart';
import 'package:promos/src/components/services/catalogos_service.dart';
import 'package:promos/src/components/uppercase_custom.dart';
import 'package:promos/src/components/util.dart';
import 'package:promos/src/screens/footer.dart';
import 'package:promos/src/screens/models/button_green_model.dart';
import 'package:http/http.dart';
import 'package:sizer/sizer.dart';

import '../constants.dart';
import 'models/appBarModel.dart';
import 'models/container_main_model.dart';

class RegisterBeneficiarioPage extends StatefulWidget {
  final from;
  RegisterBeneficiarioPage(this.from);
  @override
  _RegisterBeneficiarioPageState createState() =>
      _RegisterBeneficiarioPageState(this.from);
}

class _RegisterBeneficiarioPageState extends State<RegisterBeneficiarioPage> {
  late GlobalKey<FormState> _formKey;
  late bool _loading;
  var onPressedRegistrar;
  late BeneficiarioRegister beneficiarioRegister;
  var from;
  late List<DropdownMenuItem<EntidadFederativa>> _dropdownEntidad;
  late List<DropdownMenuItem<Municipio>> _dropdownMunicipio;
  late List<EntidadFederativa?> _entidades;
  late List<Municipio?> _municipios;
  late EntidadFederativa _selectedEntidad;
  late Municipio _selectedMunicipio;
  late CatalogosService _catalogosService;

  late FocusNode nombreFocus;
  late FocusNode apPaternoFocus;
  late FocusNode apMaternoFocus;
  late FocusNode telefonoFocus;
  late FocusNode codePhoneFocus;
  late FocusNode ciudadFocus;

  late bool _name;
  late bool _lastName;
  late bool _secondLastName;
  late bool _phone;
  late bool _phoneCode;
  late bool _estadoEmpty;
  late bool _municipioEmpty;
  late bool _ciudadEmpty;
  late bool _isCDMX;

  _RegisterBeneficiarioPageState(this.from);

  @override
  void initState() {
    _formKey = GlobalKey<FormState>();
    _loading = false;
    _catalogosService = new CatalogosService();
    _entidades = [];
    _municipios = [];
    this._fetchEntidades();
    this._fetchMunicipios();

    beneficiarioRegister = new BeneficiarioRegister();
    apPaternoFocus = new FocusNode();
    telefonoFocus = new FocusNode();
    apMaternoFocus = new FocusNode();
    nombreFocus = new FocusNode();
    codePhoneFocus = new FocusNode();
    ciudadFocus = new FocusNode();

    _name = false;
    _lastName = false;
    _secondLastName = false;
    _phone = false;
    _phoneCode = false;
    _estadoEmpty = false;
    _municipioEmpty = false;
    _ciudadEmpty = false;
    _isCDMX = false;

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    _dropdownEntidad = buildDropdownMenuItemsEntidad(_entidades);
    _dropdownMunicipio = buildDropdownMenuItemsMunicipio(_municipios);
    if (!_loading) {
      onPressedRegistrar = () => _registrarBeneficiario(context);
    } else {
      onPressedRegistrar = null;
    }
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Container(decoration: kColorBodyScreen),
        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBarModel(
            title: "CONTACTOS",
            description: "Administra tus contactos",
            iconAppBar: Icons.group,
          ),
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
          // bottomNavigationBar: BottomAppBar(
          //     color: Colors.transparent, elevation: 0, child: Footer()),
          persistentFooterButtons: [Footer(true)],
        )
      ],
    );
  }

  Widget _getBody(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: <Widget>[
          ContainerMainModel(
            titleScreen: "Alta de nuevo contacto",
            titleBodyScreen: '',
          ),
          Container(
            height: 56.0.h,
            child: Column(
              children: <Widget>[
                Expanded(
                  child: _getForm(context),
                ),
              ],
            ),
          ),
          ButtonGreenModel(
              textButton: _loading ? "REGISTRANDO..." : "REGISTRAR CONTACTO",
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
          margin: EdgeInsets.only(top: 3.5.h, left: 6.6.w, right: 6.6.w),
          child: Column(
            children: <Widget>[
              Container(
                  child: TextFormField(
                    enabled: !_loading,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        setState(() {
                          _name = true;
                          FocusScope.of(context).requestFocus(this.nombreFocus);
                        });
                        return "Nombre obligatorio";
                      } else {
                        setState(() {
                          _name = false;
                        });
                      }
                      return null;
                    },
                    onSaved: (value) {
                      beneficiarioRegister.nombre = value!.trim().toUpperCase();
                      _name = false;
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
                          borderSide:
                              BorderSide(color: kColorWrongField, width: 2.0)),
                      contentPadding: EdgeInsets.only(
                          left: 3.0.w, top: 1.0.h, bottom: 1.0.h),
                      fillColor: kColorWhite,
                      filled: true,
                      hintText: "*Nombre(s)",
                      hintStyle: TextStyle(
                        fontSize: 11.0.sp,
                        color: kColorDarkGray,
                      ),
                      suffixIcon: Padding(
                        padding: EdgeInsets.only(right: 3.3.w),
                        child: Icon(
                          Icons.person,
                          color: _name ? kColorWrongField : kColorDarkBlue,
                          size: 6.0.w,
                        ),
                      ),
                    ),
                  ),
                  margin: EdgeInsets.only(bottom: 2.0.h)),
              Container(
                  child: TextFormField(
                    enabled: !_loading,
                    validator: (value) {
                      // ignore: missing_return
                      if (value == null || value.isEmpty) {
                        setState(() {
                          _lastName = true;
                          FocusScope.of(context)
                              .requestFocus(this.apPaternoFocus);
                        });
                        return "Apellido paterno obligatorio";
                      } else {
                        setState(() {
                          _lastName = false;
                        });
                      }
                      return null;
                    },
                    onSaved: (value) {
                      beneficiarioRegister.apPaterno =
                          value!.trim().toUpperCase();
                      _lastName = false;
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
                      errorStyle:
                          TextStyle(fontSize: 10.0.sp, color: kColorWrongField),
                      errorBorder: OutlineInputBorder(
                          borderSide:
                              BorderSide(color: kColorWrongField, width: 2.0)),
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
                          color: _lastName ? kColorWrongField : kColorDarkBlue,
                          size: 6.0.w,
                        ),
                      ),
                    ),
                  ),
                  margin: EdgeInsets.only(bottom: 2.0.h)),
              Container(
                  child: TextFormField(
                    enabled: !_loading,
                    validator: (value) {
                      // ignore: missing_return
                      if (value == null || value.isEmpty) {
                        setState(() {
                          _secondLastName = true;
                          FocusScope.of(context)
                              .requestFocus(this.apMaternoFocus);
                        });
                        return "Apellido materno obligatorio";
                      } else {
                        setState(() {
                          _secondLastName = false;
                        });
                      }
                      return null;
                    },
                    onSaved: (value) {
                      beneficiarioRegister.apMaterno =
                          value!.trim().toUpperCase();
                      _secondLastName = false;
                    },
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
                        hintText: "*Apellido Materno",
                        hintStyle: TextStyle(
                          fontSize: 11.0.sp,
                          color: kColorDarkGray,
                        ),
                        suffixIcon: Padding(
                          padding: EdgeInsets.only(right: 3.3.w),
                          child: Icon(
                            Icons.person,
                            color: _secondLastName
                                ? kColorWrongField
                                : kColorDarkBlue,
                            size: 6.0.w,
                          ),
                        )),
                  ),
                  margin: EdgeInsets.only(bottom: 2.0.h)),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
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
                            focusNode: this.codePhoneFocus,
                            onSaved: (value) {
                              _phoneCode = false;
                              beneficiarioRegister.codigoPais =
                                  int.parse(value!);
                            },
                            hint: Text(
                              "*Código",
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
                          // ignore: missing_return
                          if (value == null || value.isEmpty) {
                            setState(() {
                              _phone = true;
                              FocusScope.of(context)
                                  .requestFocus(this.telefonoFocus);
                            });
                            return "Celular obligatorio";
                          } else {
                            setState(() {
                              _phone = false;
                            });
                          }
                          return null;
                        },
                        onSaved: (value) {
                          beneficiarioRegister.telefono =
                              int.parse(value!.trim());
                          _phone = false;
                        },
                        focusNode: this.telefonoFocus,
                        textInputAction: TextInputAction.next,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          LengthLimitingTextInputFormatter(10),
                          FilteringTextInputFormatter.digitsOnly
                        ],
                        style: TextStyle(fontSize: 11.0.sp),
                        decoration: InputDecoration(
                            focusedErrorBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                  color: kColorWrongField, width: 2.0),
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
                            hintText: "*Celular",
                            hintStyle: TextStyle(
                              fontSize: 11.0.sp,
                              color: kColorDarkGray,
                            ),
                            suffixIcon: Padding(
                              padding: EdgeInsets.only(right: 3.3.w),
                              child: Icon(
                                Icons.smartphone,
                                color:
                                    _phone ? kColorWrongField : kColorDarkBlue,
                                size: 6.0.w,
                              ),
                            )),
                      ),
                      margin: EdgeInsets.only(bottom: 2.0.h)),
                ],
              ),
              Container(),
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
                      beneficiarioRegister.ciudad = value!.trim().toUpperCase();
                    },
                    focusNode: this.ciudadFocus,
                    // onEditingComplete: () => showMunicipio(context),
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
            ],
          ),
        ),
      ),
    );
  }

  List<DropdownMenuItem<EntidadFederativa>> buildDropdownMenuItemsEntidad(
      List entidades) {
    List<DropdownMenuItem<EntidadFederativa>> items = [];
    for (EntidadFederativa entidad in entidades) {
      items.add(DropdownMenuItem(value: entidad, child: Text(entidad.nombre)));
    }
    return items;
  }

  List<DropdownMenuItem<Municipio>> buildDropdownMenuItemsMunicipio(
      List municipios) {
    List<DropdownMenuItem<Municipio>> items = [];
    for (Municipio municipio in municipios) {
      items.add(
          DropdownMenuItem(value: municipio, child: Text(municipio.nombre)));
    }
    return items;
  }

  onChangeDropdownItemEntidad(EntidadFederativa selectedEntidad) {
    setState(() {
      _selectedEntidad = selectedEntidad;
      _estadoEmpty = false;
      if (_selectedEntidad != null && _selectedEntidad.codigo == "CMX") {
        _isCDMX = true;
      } else {
        _isCDMX = false;
      }
    });
  }

  onChangeDropdownItemMunicipio(Municipio selectedMunicipio) {
    setState(() {
      _selectedMunicipio = selectedMunicipio;
      _municipioEmpty = false;
    });
  }

  void _fetchEntidades() {
    _catalogosService.getEntidades("MEX").then((value) {
      if (value != null) {
        setState(() => _entidades = value);
      }
    });
  }

  void _fetchMunicipios() {
    _catalogosService.getMunicipios("CMX").then((value) {
      if (value != null) {
        setState(() => _municipios = value);
      }
    });
  }

  onChangeDropdownItemCode(String? selectedCode) {
    //print("Cambio de codigo");
    //print(selectedCode);
    //setState(() => _selectedCode = selectedCode);
  }

  void requestFocus(BuildContext context, FocusNode focusNode) {
    FocusScope.of(context).requestFocus(focusNode);
  }

  Future<void> _registrarBeneficiario(BuildContext context) async {
    if (_formKey.currentState!.validate() && _selectedEntidad != null) {
      if (_isCDMX && _selectedMunicipio == null) {
        setState(() => _municipioEmpty = true);
        return;
      }
      _formKey.currentState?.save();
      setState(() => _loading = true);
      beneficiarioRegister.entidad = _selectedEntidad;
      beneficiarioRegister.municipio = _selectedMunicipio;
      //print(jsonEncode(beneficiarioRegister));
      BeneficiarioService beneficiarioService = new BeneficiarioService();
      String? token = await Util.storage.read(key: "token");
      Response? response =
          await beneficiarioService.create(beneficiarioRegister, token!);
      if (response?.statusCode == 200) {
        Beneficiario? beneficiario =
            Beneficiario.fromJson(jsonDecode(Util.utf8convert(response!.body)));

        if (beneficiario!.idBeneficiario != null) {
          setState(() => _loading = false);
          Navigator.of(context).popAndPushNamed("/contactoSuccess",
              arguments: {"beneficiario": beneficiario, "from": from});
        } else {
          setState(() => _loading = false);
          ResponseGeneric? responseGeneric = ResponseGeneric.fromJson(
              jsonDecode(Util.utf8convert(response.body)));
          Util.showAlertDialog(
              context, "Registro fallido", responseGeneric!.message);
        }
      } else {
        setState(() => _loading = false);
        Util.showServiceNotAvailable(context);
      }
    } else if (_selectedEntidad == null) {
      setState(() => _estadoEmpty = true);
    }
  }
}
