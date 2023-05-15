// ignore_for_file: no_logic_in_create_state, non_constant_identifier_names

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:promos/src/providers/temaProvider.dart';
import 'package:promos/src/screens/footer.dart';
import 'package:promos/src/screens/models/button_green_icon_home_model.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../components/responsesSOAP/login_result.dart';

class HomePage extends StatefulWidget {
  final LoginResult? loginResponse;
  const HomePage(this.loginResponse, {Key? key}) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api
  _HomePageState createState() => _HomePageState(loginResponse);
}

class _HomePageState extends State<HomePage> {
  late double dolarValue;
  late LoginResult? loginResponse;
  _HomePageState(this.loginResponse);
  late String name;
  late bool colorPreference;

  @override
  void initState() {
    _getSessionName();
    //_getExhange();
    super.initState();
    //_initializeTimer();
  }

  @override
  Widget build(BuildContext context) {
    final temaProvider = Provider.of<TemaProvider>(context);
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Scaffold(
          //backgroundColor: Colors.green,
          appBar: AppBar(
            automaticallyImplyLeading: false,
            toolbarHeight: 6.0.h,
            backgroundColor: const Color(0xFF1f5c76),
            flexibleSpace: Container(
              margin: EdgeInsets.only(left: 2.h),
              //width: 3.0.w,
              //height: 10.h,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                image: DecorationImage(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.bottomLeft,
                    image: AssetImage("assets/images/icon_hamburger.png"),
                ),
              ),
            ),
          ),
          body: Center(
            child: FractionallySizedBox(
              // widthFactor: 0.84, // between 0 and 1
              widthFactor: 1.00,
              heightFactor: 1.00,
              alignment: Alignment.topCenter,
              child: _getBody(context, temaProvider),
            ),
          ),
          // bottomNavigationBar: BottomAppBar(
          //     color: Colors.transparent, elevation: 0, child: Footer()),
          persistentFooterButtons: const [Footer(false)],
        )
      ],
    );
  }

  Widget _getBody(BuildContext context, TemaProvider temaProvider) {
    return SingleChildScrollView(
      child: Column(
        children: <Widget>[
          ButtonGreenIconHomeModel(
            textButton: "ADMINISTRAR TURNO",
            iconButton: "assets/images/icon_admin_turno.svg",
            color1: const Color(0xFF44b6e8),
            color2: const Color(0xFF09358a),
            onPressedButton: () => _goto_AdminTurno(context),
          ),
          ButtonGreenIconHomeModel(
              textButton: "NUEVO TICKET",
              iconButton: "assets/images/icon_nuevo_ticket.svg",
              color1: const Color(0xFFd76b6b),
              color2: const Color(0xFF800808),
              onPressedButton: () => _goto_NuevoTicket(context)),
          ButtonGreenIconHomeModel(
              textButton: "PAGAR TICKET",
              iconButton: "assets/images/icon_pagar_ticket.svg",
              color1: const Color(0xFF7bca60),
              color2: const Color(0xFF091d02),
              onPressedButton: () => _gotoPagarTicket(context)),
          ButtonGreenIconHomeModel(
              textButton: "REPORTES",
              iconButton: "assets/images/icon_reportes.svg",
              color1: const Color(0xFFffa449),
              color2: const Color(0xFFb56910),
              onPressedButton: () => _gotoReportesPage(context)),
        ],
      ),
    );
  }

  Future<void> _getSessionName() async {
    /*
    if (loginResponse == null) {
      // dynamic strC = await FlutterSession().get("cliente");
      String? strC = await Util.storage.read(key: "sessionId");
      Cliente? cliente = Cliente.fromJson(jsonDecode(strC!));
      setState(() => name = cliente!.nombre);
    } else {
      setState(() => name = loginResponse?.sessionId.toString());
    }
     */
  }

  Future<void> _gotoReportesPage(BuildContext context) async {
    Navigator.of(context).pushNamed('/nuevoReporte');
  }

  _goto_NuevoTicket(BuildContext context) {
    Navigator.of(context).pushNamed("/nuevoTicket");
  }

  _goto_AdminTurno(BuildContext context) {
    Navigator.of(context).pushNamed("/adminTurno");
  }

  Future<void> _gotoPagarTicket(BuildContext context) async {
    Navigator.of(context).pushNamed('/pagarTicket');
  }

}
