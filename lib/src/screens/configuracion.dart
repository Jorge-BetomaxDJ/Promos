// ignore_for_file: unused_field, library_private_types_in_public_api, prefer_typing_uninitialized_variables, use_build_context_synchronously

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:promos/src/constants.dart';
import 'package:sizer/sizer.dart';

import '../components/responsesSOAP/get_session_info_result.dart';
import '../components/util.dart';
import 'footer.dart';
import 'models/appBarModel.dart';

class Configuracion extends StatefulWidget {
  const Configuracion({
    Key? key,
  }) : super(key: key);

  @override
  _Configuracion createState() => _Configuracion();
}

class _Configuracion extends State<Configuracion> {
  late String? _nombreImpresora = "";
  final nombreImpresoraTEC = TextEditingController();
  late GetSessionInfoResult getSessionInfoResult;

  //final folioTEC = TextEditingController();
  final cantTicketTEC = TextEditingController();

  var _errorMessage;

  @override
  void initState() {
    _nombreImpresora = "";
    super.initState();

    _consultarConfiguracion();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Scaffold(
          backgroundColor: kColorBody,
          appBar: AppBarModel(
            title: "CONFIGURACION",
          ),
          body: SingleChildScrollView(
              child: Column(children: [
            Center(
                child: Container(
              width: 80.0.w,
              //height: 80.0.h,
              padding: EdgeInsets.only(top: 1.0.h),
              alignment: Alignment.topCenter,
              child: _getBody(context),
            )),
          ])),
          persistentFooterButtons: const [Footer(true)],
        )
      ],
    );
  }

  Widget _getBody(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text("Nombre impresora",
            style: TextStyle(
                fontSize: 18.0.sp,
                color: kColorWhite,
                fontWeight: FontWeight.bold)),
        TextFormField(
            controller: nombreImpresoraTEC,
            //enabled: !_sessionb,
            onSaved: (value) {
              _nombreImpresora = value!;
            },
            //focusNode: sessionFocus,
            style: TextStyle(fontSize: 16.0.sp, color: kColorDarkGray),
            decoration: InputDecoration(
                counterText: "",
                errorStyle: TextStyle(
                  fontSize: 16.0.sp,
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
                contentPadding:
                    EdgeInsets.only(top: 1.30.h, bottom: 1.30.h, left: 4.44.w),
                fillColor: kColorWhite,
                filled: true,
                suffixIcon: Padding(
                  padding: EdgeInsets.only(right: 3.3.w),
                  child: Icon(
                    Icons.abc,
                    color: kColorGreenButton,
                    size: 6.0.w,
                  ),
                ),
                //hintText: "session",
                hintStyle: TextStyle(
                    fontSize: 16.0.sp,
                    color: kColorDarkGray,
                    fontWeight: FontWeight.normal))),
        ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: kColorBTNAzulB,
              foregroundColor: kColorBTNAzulL,
            ),
            onPressed: () {
              _guardarConfiguracion(context);
            },
            child: Text(
              'GUARDAR',
              style: TextStyle(fontSize: 16.0.sp),
            )),
      ],
    );
  }

  Future<void> _consultarConfiguracion() async {
    _nombreImpresora = await Util.storage.read(key: "nombreImpresora");

    nombreImpresoraTEC.text = _nombreImpresora!;
    if (kDebugMode) {
      print(_nombreImpresora);
    }
  }

  Future<void> _guardarConfiguracion(BuildContext context) async {
    await Util.storage
        .write(key: "nombreImpresora", value: nombreImpresoraTEC.text);
    _showMyDialog(context);
  }

  Future<void> _showMyDialog(BuildContext context) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Configuracion Guardada',
              style: TextStyle(fontSize: 14.0.sp), textAlign: TextAlign.center),
          content: SingleChildScrollView(child: Container()),
          actions: <Widget>[
            TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(
                  "OK",
                  style: TextStyle(fontSize: 12.0.sp),
                )),
          ],
        );
      },
    );
  }
}
