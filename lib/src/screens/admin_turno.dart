import 'package:promos/src/constants.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../components/util.dart';
import 'footer.dart';
import 'models/appBarModel.dart';


class AdminTurno extends StatefulWidget {
  const AdminTurno({super.key});
  @override
  _AdminTurnoState createState() => _AdminTurnoState();
}

class _AdminTurnoState extends State<AdminTurno> {

  late  bool _nuevo = false;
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
      print("Sesion id: ");
      print(_sessionId);
      print(_sessionId == "0");

      setState(() {
        _nuevo = _sessionId == "0";
        print("nuevo ");
        print(_nuevo);
      });
  }

  @override
  Widget build(BuildContext context) {
    //asyncMethod();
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
          SizedBox(
            //decoration: kColorBodyScreen,
            width: 80.0.w,
            height: 70.h,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  "Seleccione una opción",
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
                  child: const Text('Abrir turno')
                ),
                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kColorBTNAzulB,
                      foregroundColor: kColorBTNAzulL,
                    ),
                    onPressed: !_nuevo ? () => _goto_GetTurno(context) : null,
                    child: const Text('Modificar turno')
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
    Navigator.of(context).pushNamed("/abrirTurno");
  }





}
