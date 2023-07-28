// ignore_for_file: library_private_types_in_public_api, non_constant_identifier_names

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:promos/src/constants.dart';
import 'package:sizer/sizer.dart';

import '../components/util.dart';
import 'footer.dart';
import 'models/appBarModel.dart';

class AdminTurno extends StatefulWidget {
  const AdminTurno({
    Key? key,
  }) : super(key: key);
  @override
  _AdminTurnoState createState() => _AdminTurnoState();
}

class _AdminTurnoState extends State<AdminTurno> {
  late bool _nuevo = false;
  late String? _sessionId = "";

  @override
  void initState() {
    super.initState();
    /*
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      _sessionId = await Util.storage.read(key: "sessionId");
    });
     */
    asyncMethod();

    //print("Sesion id: ");
    //print(_sessionId);
  }

  Future<void> asyncMethod() async {
    _sessionId = await Util.storage.read(key: "sessionId");
    if (kDebugMode) {
      print("Sesion id: ");
      print(_sessionId);
      print(_sessionId == "0");
    }

    setState(() {
      _nuevo = _sessionId == "0";
      //print("nuevo ");
      //print(_nuevo);
    });
  }

  @override
  Widget build(BuildContext context) {
    //asyncMethod();
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Scaffold(
          backgroundColor: kColorBody,
          appBar: AppBarModel(
            title: "ADMNISTRAR TURNO",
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
              ))
            ]),
          ),
          persistentFooterButtons: const [Footer(true)],
        )
      ],
    );
  }

  Widget _getBody(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text("Seleccione una opción",
            style: TextStyle(
                fontSize: 18.0.sp,
                color: kColorWhite,
                fontWeight: FontWeight.bold)),
        ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: kColorBTNAzulB,
              foregroundColor: kColorBTNAzulL,
            ),
            onPressed: _nuevo ? () => _goto_Abrirturno(context) : null,
            child: const Text(
              'Abrir turno',
              style: TextStyle(fontSize: 16.0),
            )),
        ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: kColorBTNAzulB,
              foregroundColor: kColorBTNAzulL,
              //minimumSize: Size.fromHeight(50.0.sp),
            ),
            onPressed: !_nuevo ? () => _goto_GetTurno(context) : null,
            child: const Text(
              'Modificar turno',
              style: TextStyle(fontSize: 16.0),
            )),
      ],
    );
  }

  _goto_GetTurno(BuildContext context) {
    Navigator.of(context).pushNamed("/getTurno");
  }

  _goto_Abrirturno(BuildContext context) {
    Navigator.of(context).pushNamed("/abrirTurno");
  }
}
