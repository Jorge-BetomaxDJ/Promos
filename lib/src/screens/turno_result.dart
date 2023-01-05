import 'package:promos/src/constants.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'footer.dart';
import 'models/appBarModel.dart';

class TurnoResult extends StatefulWidget {
  final bool resultado;
  final String accion;
  TurnoResult(this.resultado, this.accion);

  @override
  _TurnoResultState createState() => _TurnoResultState(this.resultado, this.accion);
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
        Container(
          decoration: BoxDecoration(
              image: DecorationImage(
                  image: const AssetImage("assets/images/bitmap.png"),
                  colorFilter: ColorFilter.mode(
                      Colors.white.withOpacity(0.95), BlendMode.dstATop),
                  fit: BoxFit.cover)),
        ),
        Scaffold(
          backgroundColor: kColorBody,
          appBar: AppBarModel(
            title: "ADMINISTRAR TURNO",
            description: "RESULTADO TURNO",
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
              //decoration: kColorBodyScreen,
              width: 80.0.w,
              height: 70.h,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Visibility(
                    visible: resultado,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        IconButton(
                          icon: const Icon(Icons.check_circle),
                          color: Colors.green,
                          onPressed: () {},
                        ),
                        if (accion == "crear")
                          Text("TURNO NUEVO CREADO CORRECTAMENTE")
                        else
                          Text("TURNO CERRADO CORRECTAMENTE")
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
                          color: Colors.red,
                          onPressed: () {},
                        ),
                        if (accion == "crear")
                          Text("NO SE PUDO CREAR TURNO")
                        else
                          Text("NO SE PUDO CERRAR TURNO")
                      ],
                    ),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kColorBTNAzulB,
                      foregroundColor: kColorBTNAzulL,
                    ),
                      onPressed: resultado ?
                                (accion == "crear") ?
                                  () => _goto_GetTurno(context)
                                :
                                  () => _goto_Abrirturno(context)
                                : null,
                    child: (accion == "crear") ?
                              Text('Modificar Turno')
                            :
                          Text('Abrir Tuevo Turno')
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kColorBTNRojoB,
                      foregroundColor: kColorWhite,
                    ),
                    onPressed: () => _goto_Home(context),
                    child: Text('Cerrar'),
                  ),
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
    Navigator.of(context).pushNamed("/abrirTurno");
  }

  _goto_Home(BuildContext context) {
    //Navigator.of(context).popAndPushNamed("/home");
    Navigator.of(context).pushNamed("/home");
    //Navigator.of(context).pushNamedAndRemoveUntil('/', (Route<dynamic> route) => false);
    //Navigator.of(context).pushNamed("/abrirTurno");
  }

}
