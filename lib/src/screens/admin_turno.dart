import 'dart:convert';

import 'package:promos/src/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';
import 'package:xml/xml.dart';
import 'package:xml2json/xml2json.dart';

import 'footer.dart';
import 'models/appBarModel.dart';


class AdminTurno extends StatefulWidget {
  const AdminTurno({super.key});
  @override
  _AdminTurnoState createState() => _AdminTurnoState();
}

class _AdminTurnoState extends State<AdminTurno> {

  late  bool _isUpdate = false;
  late  bool _isError = false; //false
  late  bool _isSuccess = false; //false


  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Container(
          decoration: BoxDecoration(
              image: DecorationImage(
                  image: const AssetImage("assets/images/bitmap.png"),
                  colorFilter: ColorFilter.mode(
                      Colors.white.withOpacity(0.95), BlendMode.dstATop),
                  fit: BoxFit.cover)),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBarModel(
            title: "ADMNISTRAR TURNO",
            description: "ADMNISTRAR",
            iconAppBar: Icons.credit_card,
          ),
          body: Center(
            child: FractionallySizedBox(
              widthFactor: 1.00, // between 0 and 1
              heightFactor: 1.00,
              alignment: Alignment.topCenter,
              child: _getBody(context),
            ),
          ),
          persistentFooterButtons: [Footer(true)],
        )
      ],
    );
  }

  Widget _getBody(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: <Widget>[

          Container(
            decoration: kColorBodyScreen,
            width: 80.0.w,
            height: 70.h,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Visibility(
                  visible: _isError,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      IconButton(
                        icon: const Icon(Icons.cancel),
                        color: Colors.red,
                        onPressed: () {},
                      ),
                      Text("ERROR NO SE CERRAR EL TURNO INTENTELO DE NUEVO"),
                    ],
                  ),
                ),
                Visibility(
                  visible: _isSuccess,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      IconButton(
                        icon: const Icon(Icons.check),
                        color: Colors.green,
                        onPressed: () {},
                      ),
                      Text("EL TURNO SE CERRO CORRECTAMENTE"),
                    ],
                  ),
                ),
                Text(
                  "Seleccione una opción",
                    style: TextStyle(
                        fontSize: 18.0.sp,
                        color: kColorWhite,
                        fontWeight: FontWeight.bold)),
                TextButton(
                  style: ButtonStyle(
                    foregroundColor: MaterialStateProperty.all<Color>(Colors.blue),
                  ),
                  onPressed: () => _goto_Abrirturno(context),
                  child: Text('Abrir turno'),
                ),
                Visibility(
                  visible: _isUpdate,
                  child: Container(
                    child: Text(
                      "Ingrese el número de Folio",
                      style: TextStyle(fontSize: 14.0.sp, color: kColorWhite),
                    ),
                    margin: EdgeInsets.only(bottom: 1.30.h, top: 5.20.h),
                  ),
                ),
                TextButton(
                  style: ButtonStyle(
                    foregroundColor: MaterialStateProperty.all<Color>(Colors.blue),
                  ),
                  onPressed: () => _goto_GetTurno(context),
                  child: Text('Modificar turno'),
                )
              ],
            ),
          ),
        ],
      )
    );
  }


  _goto_GetTurno(BuildContext context) {
    Navigator.of(context).pushNamed("/getTurno");
  }
  _goto_Abrirturno(BuildContext context) {
    Navigator.of(context).pushNamed("/getTurno");
  }





}
