import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:promos/src/screens/configuracion.dart';
import 'package:promos/src/screens/reporteLiquidacionTendero.dart';
import 'package:promos/src/screens/reporte_product_detail.dart';
import 'package:promos/src/screens/reporte_product_detail_ticket.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import 'components/responsesSOAP/GetLastTop10TicketCreatesResult.dart';
import 'components/responsesSOAP/login_result.dart';
import 'components/responsesSOAP/ticket_result.dart';
import 'components/util.dart';
import 'providers/temaProvider.dart';
import 'screens/abrir_turno.dart';
import 'screens/account_bank_success_screen.dart';
import 'screens/admin_turno.dart';
import 'screens/edit_beneficiario_correct.dart';
import 'screens/get_turno.dart';
import 'screens/home_page.dart';
import 'screens/imprimir_ticket.dart';
import 'screens/imprimir_ticket_pagado.dart';
import 'screens/imprimir_ultimos10.dart';
import 'screens/intro_screen.dart';
import 'screens/loading_init_app_page.dart';
import 'screens/login_page.dart';
import 'screens/nuevo_ticket.dart';
import 'screens/pagar_tiket.dart';
import 'screens/register_success.dart';
import 'screens/reporteUltimos10tikets.dart';
import 'screens/reportes.dart';
import 'screens/turno_result.dart';

class MyApp extends StatefulWidget {
  const MyApp({
    Key? key,
  }) : super(key: key);
  @override
  // ignore: library_private_types_in_public_api
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // ignore: prefer_typing_uninitialized_variables
  var _initialized;
  final String _deviceToken = "";
  // bool _error;
  @override
  void initState() {
    _initialized = true;
    // _error = false;
    if (kDebugMode) {
      print(
          "----------------------------------------------------Iniciando plicacion 2 ----------------------------------------------------");
    }
    //Util.storage.write(key: "pangeaInitSession", value: "false");
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // if (_error) {
    //   return Container();
    // }
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
    return Sizer(builder: (context, orientation, screenType) {
      return ChangeNotifierProvider(
        create: (context) => TemaProvider(),
        child: GestureDetector(
          onTap: () {
            //print('onTap');
            Util.initializeTimer(context);
          },
          onPanDown: (_) => Util.initializeTimer(context),
          onPanUpdate: (_) => Util.initializeTimer(context),
          onPanEnd: (_) => Util.initializeTimer(context),
          onLongPress: () {
            //print('onLongPress');
            Util.initializeTimer(context);
          },
          child: MaterialApp(
            title: 'Material App',
            initialRoute: "/",
            debugShowCheckedModeBanner: false,
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate
            ],
            supportedLocales: const [Locale('en'), Locale('es')],
            theme: ThemeData(
                //textTheme: GoogleFonts.openSansTextTheme(),
                brightness: Brightness.light,
                primaryColor: Colors.blue,
                colorScheme: ColorScheme.fromSwatch()
                    .copyWith(secondary: Colors.blue[300])),
            onGenerateRoute: (RouteSettings settings) {
              return MaterialPageRoute(builder: (BuildContext context) {
                switch (settings.name) {
                  case "/":
                    return _initialized
                        ? LoginPage(_deviceToken)
                        : const LoadingInitAppPage();
                  case "/home":
                    LoginResult? loginResponse =
                        settings.arguments as LoginResult?;
                    return HomePage(loginResponse);
                  case "/introduction":
                    LoginResult? loginResponse =
                        settings.arguments as LoginResult?;
                    return IntroScreen(loginResponse!);
                  case "/editBeneficiarioCorrect":
                    return const EditBeneficiarioCorrect();
                  case "/bankSuccesScreen":
                    return const AccountBankSuccessScreen();
                  case "/registerSuccess":
                    return const RegisterSuccess();
                  case "/loadingInitApp":
                    return const LoadingInitAppPage();
                  case ("/nuevoTicket"):
                    return const NuevoTicket();
                  case ("/adminTurno"):
                    return const AdminTurno();
                  case ("/getTurno"):
                    return const GetTurno();
                  case ("/abrirTurno"):
                    return const AbrirTurno();
                  case ("/turnoResultado"):
                    Map? args = settings.arguments as Map?;
                    return TurnoResult(args!["succes"], args["action"]);
                  case ("/imprimirTicket"):
                    CreateNewTicketResult createNewTicketResult =
                        settings.arguments as CreateNewTicketResult;
                    return ImprimirTicket(createNewTicketResult);
                  case ("/pagarTicket"):
                    return const PagarTiket();
                  case ("/nuevoReporte"):
                    return const Reportes();
                  case ("/imprimirTicketPagado"):
                    CreateNewTicketResult createNewTicketResult =
                        settings.arguments as CreateNewTicketResult;
                    return ImprimirTicketPagado(createNewTicketResult);
                  case ("/ultimos10Tickets"):
                    return const ReporteUltimos10();
                  case ("/imprimirUltimos10"):
                    GetLastTop10TicketCreatesResult lastTop10TicketResult =
                        settings.arguments as GetLastTop10TicketCreatesResult;
                    return ImprimirUltimos10(lastTop10TicketResult);
                  case ("/configuracion"):
                    return const Configuracion();
                  case ("/reporteProductDetail"):
                    return const ReporteProductDetail();
                  case ("/reporteLiquidacionTedero"):
                    return const ReporteLiquidacionTendero();
                  case ("/reporteProductDetailTicket"):
                    return const ReporteProductDetailTicket();
                  default:
                    return LoginPage(_deviceToken);
                }
              });
            },
          ),
        ),
      );
    });
  }
}
