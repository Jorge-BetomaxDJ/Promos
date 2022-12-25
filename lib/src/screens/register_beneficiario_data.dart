import 'dart:convert';

import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:promos/src/components/contratacion_arguments.dart';
import 'package:promos/src/components/entities/beneficiario.dart';
import 'package:promos/src/components/entities/entidad_federativa.dart';
import 'package:promos/src/components/responses/response_generic.dart';
import 'package:promos/src/components/services/beneficiario_service.dart';
import 'package:promos/src/components/services/catalogos_service.dart';
import 'package:promos/src/components/uppercase_custom.dart';
import 'package:promos/src/components/util.dart';
import 'package:promos/src/screens/models/button_green_model.dart';
import 'package:intl/intl.dart';

import '../constants.dart';
import 'footer.dart';
import 'models/appBarModel.dart';
import 'models/container_main_model.dart';
import 'package:sizer/sizer.dart';

class RegisterBeneficiarioData extends StatefulWidget {
  final ContratacionArguments contratacionArguments;
  RegisterBeneficiarioData(this.contratacionArguments);
  @override
  _RegisterBeneficiarioDataState createState() =>
      _RegisterBeneficiarioDataState(this.contratacionArguments);
}

class _RegisterBeneficiarioDataState extends State<RegisterBeneficiarioData> {
  late ContratacionArguments contratacionArguments;
  late TextEditingController _nacimientoController;
  late GlobalKey<FormState> _formKey;
  var selectedDate;
  late String _selectedGenero;
  late bool _loading;
  late bool _searching;
  late bool _ineId;
  var onPressedValidar;
  late List<DropdownMenuItem<EntidadFederativa>> _dropdownEntidad;
  late List<EntidadFederativa?> _entidades;
  late EntidadFederativa _selectedEntidad;
  late CatalogosService _catalogosService;
  late TextEditingController folioIneController;

  late FocusNode folioIneFocus;
  late FocusNode fechaNacimientoFocus;
  late FocusNode entidadFocus;
  late FocusNode emailFocus;
  late FocusNode generoFocus;

  _RegisterBeneficiarioDataState(this.contratacionArguments);

  final dateFormat =
      RegExp(r'([12]\d{3}-(0[1-9]|1[0-2])-(0[1-9]|[12]\d|3[01]))');

  late bool _formatfecha;

  @override
  void initState() {
    _formKey = GlobalKey<FormState>();
    selectedDate = DateTime.now();
    _loading = false;
    _searching = false;
    _ineId = false;
    _catalogosService = new CatalogosService();
    _entidades = [];
    this._fetchEntidades();
    folioIneController = TextEditingController();

    folioIneFocus = new FocusNode();
    fechaNacimientoFocus = new FocusNode();
    entidadFocus = new FocusNode();
    emailFocus = new FocusNode();
    generoFocus = new FocusNode();

    _formatfecha = false;

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    _dropdownEntidad = buildDropdownMenuItemsEntidad(_entidades);
    if (!_loading) {
      onPressedValidar = () => _registrarCliente(context);
    } else {
      onPressedValidar = null;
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
          body: Center(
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
            titleScreen: "Contratación de cuenta",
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
              textButton: _loading ? "VALIDANDO..." : "VALIDAR DATOS",
              onPressedButton: onPressedValidar,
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
                  child: Focus(
                    // canRequestFocus: false,
                    onFocusChange: (hasFocus) {
                      if (!hasFocus)
                        _searchIne(context, folioIneController.text);
                    },
                    child: TextFormField(
                      controller: folioIneController,
                      enabled: (!_loading && !_searching),
                      validator: (value) {
                        // ignore: missing_return
                        if (value == null || value.isEmpty) {
                          setState(() {
                            _ineId = true;
                            FocusScope.of(context)
                                .requestFocus(this.folioIneFocus);
                          });
                          return "Folio INE obligatorio";
                        } else {
                          setState(() {
                            _ineId = false;
                          });
                        }
                        return null;
                      },
                      onSaved: (value) {
                        contratacionArguments.beneficiario.folioIne =
                            value!.trim();
                        _ineId = false;
                      },
                      focusNode: this.folioIneFocus,
                      onEditingComplete: () =>
                          requestFocus(context, fechaNacimientoFocus),
                      textInputAction: TextInputAction.next,
                      inputFormatters: [
                        UpperCaseTextFormater(),
                        LengthLimitingTextInputFormatter(15),
                        FilteringTextInputFormatter.deny(RegExp(r"\s"))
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
                          // enabledBorder: OutlineInputBorder(
                          //     borderSide: BorderSide(
                          //         color: Color.fromRGBO(201, 201, 204, 1),
                          //         width: 2.0)),
                          hintText: "*Folio INE",
                          hintStyle: TextStyle(
                            fontSize: 11.0.sp,
                            color: kColorDarkGray,
                          ),
                          suffixIcon: Padding(
                            padding: EdgeInsets.only(right: 3.3.w),
                            child: _searching
                                ? SizedBox(
                                    child: CircularProgressIndicator(
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                                kColorDarkBlue)),
                                    width: 6.0.w)
                                : Icon(
                                    Icons.smartphone,
                                    color: _ineId
                                        ? kColorWrongField
                                        : kColorDarkBlue,
                                    size: 6.0.w,
                                  ),
                          )),
                    ),
                  ),
                  margin: EdgeInsets.only(bottom: 2.0.h)),
              Container(
                  child: TextFormField(
                    enabled: (!_loading && !_searching),
                    controller: _nacimientoController,
                    // ignore: missing_return
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        if (!dateFormat.hasMatch(value!)) {
                          setState(() {
                            _formatfecha = true;
                          });
                          return "Ingrese formato de fecha váido YYYY-MM-DD";
                        }
                      }
                    },
                    onSaved: (value) {
                      contratacionArguments.beneficiario.fechaNacimiento =
                          value!.trim();
                      _formatfecha = false;
                    },
                    focusNode: this.fechaNacimientoFocus,
                    onEditingComplete: () =>
                        requestFocus(context, entidadFocus),
                    textInputAction: TextInputAction.next,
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
                        // enabledBorder: OutlineInputBorder(
                        //     borderSide: BorderSide(
                        //         color: Color.fromRGBO(201, 201, 204, 1),
                        //         width: 2.0)),
                        hintText: "Fecha de nacimiento",
                        hintStyle: TextStyle(
                          fontSize: 11.0.sp,
                          color: kColorDarkGray,
                        ),
                        suffixIcon: Padding(
                          padding: EdgeInsets.only(right: 3.3.w),
                          child: Icon(
                            Icons.calendar_today,
                            color: _formatfecha
                                ? kColorWrongField
                                : kColorDarkBlue,
                            size: 6.0.w,
                          ),
                        )),
                    onTap: () => _selectDate(context),
                  ),
                  margin: EdgeInsets.only(bottom: 2.0.h)),
              Container(
                  child: TextFormField(
                    enabled: (!_loading && !_searching),
                    // ignore: missing_return
                    validator: (value) {
                      // ignore: missing_return
                      if (value == null || value.isEmpty) {
                        if (!EmailValidator.validate(value!)) {
                          setState(() {
                            FocusScope.of(context)
                                .requestFocus(this.emailFocus);
                          });
                          return "Email inválido";
                        }
                      }
                    },
                    onEditingComplete: () => requestFocus(context, generoFocus),
                    onSaved: (value) => contratacionArguments.beneficiario
                        .email = (value!.isNotEmpty ? value.trim() : null)!,
                    focusNode: this.emailFocus,
                    textInputAction: TextInputAction.next,
                    inputFormatters: [LengthLimitingTextInputFormatter(255)],
                    style: TextStyle(fontSize: 11.0.sp),
                    decoration: InputDecoration(
                        focusedErrorBorder: OutlineInputBorder(
                          borderSide:
                              BorderSide(color: kColorWrongField, width: 2.0),
                        ),
                        contentPadding: EdgeInsets.only(
                            left: 3.0.w, top: 1.0.h, bottom: 1.0.h),
                        fillColor: kColorWhite,
                        filled: true,
                        // enabledBorder: OutlineInputBorder(
                        //     borderSide: BorderSide(
                        //         color: Color.fromRGBO(201, 201, 204, 1),
                        //         width: 2.0)),
                        hintText: "Email",
                        hintStyle: TextStyle(
                          fontSize: 11.0.sp,
                          color: kColorDarkGray,
                        ),
                        suffixIcon: Padding(
                          padding: EdgeInsets.only(right: 3.3.w),
                          child: Icon(
                            Icons.email,
                            color: kColorDarkBlue,
                            size: 6.0.w,
                          ),
                        )),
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
                        hint: Text(
                          "Género",
                          style: TextStyle(
                              fontSize: 11.0.sp, color: kColorDarkGray),
                        ),
                        isExpanded: true,
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.only(
                              left: 1.0.w, top: 1.2.h, bottom: 1.2.h),
                        ),
                        style:
                            TextStyle(fontSize: 11.0.sp, color: kColorDarkBlue),
                        icon: Padding(
                          padding: EdgeInsets.only(right: 3.3.w),
                          child: Icon(
                            Icons.group,
                            color: kColorDarkBlue,
                            size: 6.0.w,
                          ),
                        ),
                        items: Util.getGeneros(),
                        onChanged: onChangeDropdownItemGenero,
                      ),
                    ),
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.only(top: 3.0.h),
                child: Text(
                  "*Esta solicitud tendrá "
                  "un costo de \$15.00 USD.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 10.0.sp, color: Color(0xff6f81b0)),
                ),
              ),
              Container(
                margin: EdgeInsets.only(top: 1.0.h),
                child: Text(
                  "Recuerda que como beneficio adicional tus primeras transacciones ¡No tendrán costo!",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 10.0.sp, color: kColorWhite),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  void requestFocus(BuildContext context, FocusNode focusNode) {
    FocusScope.of(context).requestFocus(focusNode);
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

  void _fetchEntidades() {
    _catalogosService.getEntidades("MEX").then((value) {
      if (value != null) {
        setState(() => _entidades = value);
      }
    });
  }

  List<DropdownMenuItem<EntidadFederativa>> buildDropdownMenuItemsEntidad(
      List entidades) {
    List<DropdownMenuItem<EntidadFederativa>> items = [];
    for (EntidadFederativa entidad in entidades) {
      items.add(DropdownMenuItem(value: entidad, child: Text(entidad.nombre)));
    }
    return items;
  }

  onChangeDropdownItemEntidad(EntidadFederativa selectedEntidad) {
    setState(() => _selectedEntidad = selectedEntidad);
  }

  onChangeDropdownItemGenero(String? selectedGenero) {
    setState(() => _selectedGenero = selectedGenero!);
  }

  Future<void> _registrarCliente(BuildContext context) async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState?.save();
      bool beneExist = await _searchIne(context, folioIneController.text);
      if (!beneExist) {
        switch (_selectedGenero) {
          case "Femenino":
            contratacionArguments.beneficiario.genero = "F";
            break;
          case "Masculino":
            contratacionArguments.beneficiario.genero = "M";
            break;
          default:
            contratacionArguments.beneficiario.genero = null;
            break;
        }
        contratacionArguments.beneficiario.entidad = _selectedEntidad;
        setState(() => _loading = true);
        //print(jsonEncode(contratacionArguments.beneficiario));
        BeneficiarioService beneficiarioService = new BeneficiarioService();
        String? token = await Util.storage.read(key: "token");

        ResponseGeneric? response = await beneficiarioService.edit(
            contratacionArguments.beneficiario, token!);
        if (response != null) {
          if (response.status == "true") {
            setState(() => _loading = false);
            Navigator.of(context).pushNamed('/contratacionCuentaDocuments',
                arguments: contratacionArguments);
          } else {
            setState(() => _loading = false);
            //print(response.message);
            Util.showAlertDialog(
                context, "Modificación fallida", response.message);
          }
        } else {
          setState(() => _loading = false);
          Util.showServiceNotAvailable(context);
        }
      }
    }
  }

  Future<void> _showFindBene(
      BuildContext context, Beneficiario beneficiario) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Beneficiario registrado previamente',
              style: TextStyle(fontSize: 14.0.sp), textAlign: TextAlign.center),
          content: SingleChildScrollView(
              child: Column(
            children: [
              Container(
                child: Text("Folio INE: ${beneficiario.folioIne}",
                    style: TextStyle(fontSize: 10.0.sp),
                    textAlign: TextAlign.center),
              ),
              Container(
                child: Text(
                    "Nombre: ${beneficiario.nombre} ${beneficiario.apPaterno} ${beneficiario.apMaterno}",
                    style: TextStyle(fontSize: 10.0.sp),
                    textAlign: TextAlign.center),
              ),
              Container(
                child: Text("Telefono: ${beneficiario.telefono}",
                    style: TextStyle(fontSize: 10.0.sp),
                    textAlign: TextAlign.center),
              ),
              Container(
                child: Text(
                    "¿Desea asingar este contacto a su lista de contactos?",
                    style: TextStyle(fontSize: 10.0.sp),
                    textAlign: TextAlign.center),
              ),
            ],
          )),
          actions: <Widget>[
            TextButton(
                onPressed: () {
                  setState(() => folioIneController.text = "");
                  Navigator.of(context).pop();
                },
                child: Text(
                  "Cancelar",
                  style: TextStyle(fontSize: 12.0.sp),
                )),
            TextButton(
                onPressed: () => _assignBeneficiario(context, beneficiario),
                child: Text("Aceptar", style: TextStyle(fontSize: 12.0.sp)))
          ],
        );
      },
    );
  }

  Future<bool> _searchIne(BuildContext context, String folioIne) async {
    setState(() => _searching = true);
    String? token = await Util.storage.read(key: "token");
    BeneficiarioService beneficiarioService = new BeneficiarioService();
    String? response = await beneficiarioService.searchByINE(folioIne, token!);

    if (response != null) {
      if (response.contains("idBeneficiario")) {
        Beneficiario? beneficiario =
            Beneficiario.fromJson(jsonDecode(Util.utf8convert(response)));
        //print("bene encontrado");
        await _showFindBene(context, beneficiario!);
        setState(() => _searching = false);
        return true;
      } else {
        setState(() => _searching = false);
        return false;
      }
    } else {
      setState(() => _searching = false);
      Util.showServiceNotAvailable(context);
      return true;
    }
  }

  _assignBeneficiario(BuildContext context, Beneficiario beneficiario) async {
    Navigator.of(context).pop();
    setState(() => _loading = true);
    BeneficiarioService beneficiarioService = new BeneficiarioService();
    String? token = await Util.storage.read(key: "token");

    ResponseGeneric? response =
        await beneficiarioService.assign(beneficiario, token!);
    if (response != null) {
      if (response.status == "true") {
        setState(() => _loading = false);
        Navigator.of(this.context).popAndPushNamed("/adminBeneficiarios");
      } else {
        setState(() {
          _loading = false;
          folioIneController.text = "";
        });
        Util.showAlertDialog(
            this.context, "Asignación fallida", response.message);
      }
    } else {
      setState(() => _loading = false);
      Util.showServiceNotAvailable(context);
    }
  }
}
