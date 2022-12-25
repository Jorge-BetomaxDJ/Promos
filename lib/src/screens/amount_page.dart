import 'dart:convert';
import 'dart:core';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart';
import 'package:promos/src/components/entities/envio.dart';
import 'package:promos/src/components/services/envio_service.dart';
import 'package:promos/src/components/util.dart';
import 'package:promos/src/screens/models/button_green_model.dart';
import 'package:sizer/sizer.dart';
import 'package:promos/src/constants.dart';
import 'package:promos/src/screens/models/appBarModel.dart';
import 'package:promos/src/screens/models/container_main_model.dart';
import '../constants.dart';
import 'footer.dart';
import 'package:intl/intl.dart';

class AmountPage extends StatefulWidget {
  final Envio envio;
  AmountPage(this.envio);
  @override
  _AmountPageState createState() => _AmountPageState(this.envio);
}

class _AmountPageState extends State<AmountPage> {
  late Envio envio;
  _AmountPageState(this.envio);

  late double _monto;
  late int _coin; //0 dolares, 1 pesos
  late double dolarValue;
  late double _totalTrans;
  late String _previusValue;
  late String _postValue;
  late String _stCoin;
  late String _totalTransStr;
  late String _comision;
  late GlobalKey<FormState> _formKey;
  late FocusNode cantidad;

  var myController;
  late EnvioService envioService;
  late bool isCalculated;
  late bool isCalculating;

  @override
  void initState() {
    _monto = 0;
    _totalTrans = 0;
    _totalTransStr = "0.00";
    _previusValue = "0.00";
    _postValue = "0.00";
    _comision = "0.00";
    _coin = 0;
    _stCoin = "USD";
    dolarValue = 0;
    myController = TextEditingController();
    _formKey = GlobalKey<FormState>();
    envioService = new EnvioService();
    cantidad = new FocusNode();
    isCalculated = false;
    isCalculating = false;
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
                  image: AssetImage("assets/images/bitmap.png"),
                  colorFilter: new ColorFilter.mode(
                      kColorWhite.withOpacity(0.95), BlendMode.dstATop),
                  fit: BoxFit.cover)),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBarModel(
            title: "ENVÍO",
            // description: "Realiza envíos de dinero",
            iconAppBar: Icons.swap_horiz, description: '',
          ),
          body: Center(
            child: FractionallySizedBox(
              widthFactor: 1.00,
              heightFactor: 1.00,
              alignment: Alignment.topCenter,
              child: _getBody(context),
            ),
          ),
          persistentFooterButtons: [Footer(true)],
        ),
      ],
    );
  }

  Widget _getBody(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: <Widget>[
          ContainerMainModel(
            titleScreen: "Paso 4/5: Escriba el monto",
            titleBodyScreen: '',
          ),
          Container(
            margin: EdgeInsets.only(top: 3.0.h, bottom: 1.5.h),
            child: Text(
              "¿Cuánto dinero envías?",
              style: TextStyle(
                  fontSize: 14.0.sp,
                  color: kColorDarkBlue,
                  fontWeight: FontWeight.bold),
            ),
          ),
          Container(
            height: 45.0.h,
            child: Column(
              children: <Widget>[
                Expanded(child: _getCardForm(context)),
              ],
            ),
          ),
          isCalculated
              ? ButtonGreenModel(
                  textButton: "SIGUIENTE",
                  onPressedButton: () => _goto_ConfirmPage(context),
                  loading: false)
              : Container(),
        ],
      ),
    );
  }

  Widget _getCardForm(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        margin: EdgeInsets.only(left: 6.6.w, right: 6.6.w),
        child: Column(
          children: [
            Form(
              key: _formKey,
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: Container(
                      child: TextFormField(
                        cursorColor: kColorWhite,
                        keyboardType:
                            TextInputType.numberWithOptions(signed: true),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: kColorWhite,
                            fontSize: 14.0.sp,
                            fontWeight: FontWeight.bold),
                        onSaved: (value) {
                          if (_coin == 0) {
                            _monto =
                                double.parse(_previusValue.replaceAll(",", ""));
                          } else if (_coin == 1) {
                            _monto =
                                double.parse(_postValue.replaceAll(",", ""));
                          }
                          print("Se enviaran: " + _monto.toString());
                        },
                        inputFormatters: [
                          DecimalFormatter(),
                        ],
                        controller: myController,
                        focusNode: this.cantidad,
                        //controller: _controller,
                        autofocus: true,
                        onChanged: (value) {
                          setState(() => isCalculated = false);
                        },
                        onEditingComplete: () {
                          _calcularTotal(myController.text);
                          FocusScope.of(context).unfocus();
                        },
                        // ignore: missing_return
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            setState(() {
                              FocusScope.of(context)
                                  .requestFocus(this.cantidad);
                            });
                            return "Monto a enviar obligatorio";
                          }
                        },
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
                            fillColor: Color(0xff02a7e2),
                            filled: true,
                            contentPadding: EdgeInsets.only(
                                left: 3.0.w,
                                top: 1.0.h,
                                bottom: 1.0.h,
                                right: 2.0.w),
                            border: new OutlineInputBorder(
                              borderRadius: const BorderRadius.all(
                                const Radius.circular(10.0),
                              ),
                            ),
                            //hintText: _newval,
                            hintStyle: TextStyle(
                                fontSize: 14.0.sp,
                                color: kColorWhite,
                                fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            isCalculated
                ? Column(
                    children: [
                      Container(
                        margin: EdgeInsets.only(top: 2.0.h),
                        child: Column(
                          children: <Widget>[
                            Text(
                              "En este momento usted enviará:",
                              style: TextStyle(
                                  color: kColorDarkGray,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 11.0.sp),
                            ),
                            Text(
                              _previusValue +
                                  " " +
                                  _stCoin +
                                  " = " +
                                  _postValue +
                                  " " +
                                  (_stCoin == "USD" ? "MXN." : "USD."),
                              style: TextStyle(
                                  color: kColorDarkGray,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 11.0.sp),
                            )
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 1.0.h),
                        child: Text(
                          "Costo total de la transacción \n (\$$_comision USD de comisión).",
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: kColorDarkBlue,
                              fontWeight: FontWeight.bold,
                              fontSize: 11.0.sp),
                        ),
                      ),
                      Container(
                        width: 100.0.w,
                        margin: EdgeInsets.only(top: 1.0.h),
                        padding: EdgeInsets.only(
                            left: 3.0.w,
                            top: 1.0.h,
                            bottom: 1.0.h,
                            right: 3.0.w),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                          color: Color(0xff02a7e2),
                        ),
                        child: Text(
                          "\$" + _totalTransStr + " USD",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: kColorWhite,
                              fontSize: 14.0.sp,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 2.0.h, bottom: 1.0.h),
                        child: Text(
                          "Los montos aquí mostrados son aproximados y pueden variar. "
                          "Dependen de la fecha y hora exactas en que se procese la transacción.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: kColorDarkGray,
                              // fontStyle: FontStyle.italic,
                              fontWeight: FontWeight.bold,
                              fontSize: 8.0.sp),
                        ),
                      ),
                    ],
                  )
                : Container(),
            isCalculating
                ? Container(
                    margin: EdgeInsets.only(top: 15.0.h),
                    child: CircularProgressIndicator(
                        valueColor:
                            AlwaysStoppedAnimation<Color>(kColorDarkBlue)),
                  )
                : Container(),
          ],
        ),
      ),
    );
  }

  void _calcularTotal(String value) async {
    double COMISION =
        double.parse(await Util.storage.read(key: "COMISION").toString());
    double COMISION_ENVIO =
        double.parse(await Util.storage.read(key: "COMISION_ENVIO").toString());

    setState(() => isCalculating = true);
    double usdDouble = 0;
    if (value.isNotEmpty) {
      usdDouble = double.parse(value.replaceAll(",", ""));
    }

    Util.showAlertDialog(
        context, "Servicio no disponible", "Por favor intente mas tarde");
    setState(() => isCalculating = false);
  }

  // ignore: non_constant_identifier_names
  void _goto_ConfirmPage(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState?.save();
      envio.monto = _monto;
      envio.montoRecibir = double.parse(_postValue.replaceAll(",", ""));
      Navigator.of(context).pushNamed("/confirm", arguments: envio);
    }
  }

  String numberFormat(double x) {
    List<String> parts = x.toString().split('.');
    RegExp re = RegExp(r'\B(?=(\d{3})+(?!\d))');

    parts[0] = parts[0].replaceAll(re, ',');
    if (parts.length == 1) {
      parts.add('00');
    } else {
      parts[1] = parts[1].padRight(2, '0').substring(0, 2);
    }
    return parts.join('.');
  }
}

class DecimalFormatter extends TextInputFormatter {
  final int decimalDigits;

  DecimalFormatter({this.decimalDigits = 2}) : assert(decimalDigits >= 0);

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String newText;

    if (decimalDigits == 0) {
      newText = newValue.text.replaceAll(RegExp('[^0-9]'), '');
    } else {
      newText = newValue.text.replaceAll(RegExp('[^0-9\.]'), '');
    }

    if (newText.contains('.')) {
      //in case if user's first input is "."
      if (newText.trim() == '.') {
        return newValue.copyWith(
          text: '0.',
          selection: TextSelection.collapsed(offset: 2),
        );
      }
      //in case if user tries to input multiple "."s or tries to input
      //more than the decimal place
      else if ((newText.split(".").length > 2) ||
          (newText.split(".")[1].length > this.decimalDigits)) {
        return oldValue;
      } else
        return newValue;
    }

    //in case if input is empty or zero
    if (newText.trim() == '' || newText.trim() == '0') {
      return newValue.copyWith(text: '');
    } else if (int.parse(newText) < 1) {
      return newValue.copyWith(text: '');
    }

    double newDouble = double.parse(newText);
    var selectionIndexFromTheRight =
        newValue.text.length - newValue.selection.end;

    String newString = NumberFormat("#,##0.##").format(newDouble);

    return TextEditingValue(
      text: newString,
      selection: TextSelection.collapsed(
        offset: newString.length - selectionIndexFromTheRight,
      ),
    );
  }
}
