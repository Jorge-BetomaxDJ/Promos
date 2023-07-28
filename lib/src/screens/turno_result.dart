// ignore_for_file: non_constant_identifier_names, library_private_types_in_public_api, no_logic_in_create_state

import 'package:flutter/material.dart';
import 'package:promos/src/constants.dart';
import 'package:sizer/sizer.dart';

import '../components/util.dart';
import 'footer.dart';
import 'models/appBarModel.dart';

class TurnoResult extends StatefulWidget {
  final bool resultado;
  final String accion;
  const TurnoResult(
    this.resultado,
    this.accion, {
    Key? key,
  }) : super(key: key);

  @override
  _TurnoResultState createState() => _TurnoResultState(resultado, accion);
}

class _TurnoResultState extends State<TurnoResult> {
  final bool resultado;
  final String accion;
  _TurnoResultState(this.resultado, this.accion);

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Scaffold(
          backgroundColor: kColorBody,
          appBar: AppBarModel(
            title: "ADMINISTRAR TURNO",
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
              ),
            ),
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
        Visibility(
          visible: resultado,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              IconButton(
                icon: const Icon(Icons.check_circle),
                iconSize: 50,
                color: kColorGreenAlerta,
                onPressed: () {},
              ),
              if (accion == "crear")
                Text(
                  "TURNO NUEVO CREADO CORRECTAMENTE",
                  style: TextStyle(fontSize: 16.0.sp, color: kColorGreenAlerta),
                  textAlign: TextAlign.center,
                )
              else
                Text(
                  "TURNO CERRADO CORRECTAMENTE",
                  style: TextStyle(fontSize: 16.0.sp, color: kColorGreenAlerta),
                  textAlign: TextAlign.center,
                )
            ],
          ),
        ),
        Visibility(
          visible: !resultado,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              IconButton(
                icon: const Icon(Icons.cancel),
                iconSize: 50,
                color: Colors.red,
                onPressed: () {},
              ),
              if (accion == "crear")
                Text(
                  "NO SE PUDO CREAR TURNO",
                  style: TextStyle(fontSize: 16.0.sp, color: kColorRojoAlerta),
                  textAlign: TextAlign.center,
                )
              else
                Text(
                  "NO SE PUDO CERRAR TURNO",
                  style: TextStyle(fontSize: 16.0.sp, color: kColorRojoAlerta),
                  textAlign: TextAlign.center,
                )
            ],
          ),
        ),
        ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: kColorBTNAzulB,
              foregroundColor: kColorBTNAzulL,
            ),
            onPressed: resultado
                ? (accion == "crear")
                    ? () => _goto_GetTurno(context)
                    : () => _goto_Abrirturno(context)
                : null,
            child: (accion == "crear")
                ? const Text('Modificar Turno')
                : const Text('Abrir Tuevo Turno')),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: kColorBTNRojoB,
            foregroundColor: kColorWhite,
          ),
          onPressed: () => _goto_Home(context),
          child: const Text('Cerrar'),
        ),
      ],
    );
  }

  _goto_GetTurno(BuildContext context) {
    Navigator.of(context).pushNamed("/getTurno");
  }

  _goto_Abrirturno(BuildContext context) {
    Navigator.of(context).pushNamed("/abrirTurno");
  }

  _goto_Home(BuildContext context) {
    //Navigator.of(context).popAndPushNamed("/home");
    //Navigator.of(context).pushNamed("/home");
    //Navigator.of(context).pushNamedAndRemoveUntil('/', (Route<dynamic> route) => false);
    //Navigator.of(context).pushNamed("/abrirTurno");
    Util.cerrarSession(context);
  }
}
