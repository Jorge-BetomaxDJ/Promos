import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:promos/src/components/util.dart';
import 'package:promos/src/providers/temaProvider.dart';
import 'package:promos/src/screens/abrir_turno.dart';
import 'package:promos/src/screens/account_bank_success_screen.dart';
import 'package:promos/src/screens/edit_beneficiario_correct.dart';
import 'package:promos/src/screens/get_turno.dart';
import 'package:promos/src/screens/home_page.dart';
import 'package:promos/src/screens/imprimir_ticket.dart';
import 'package:promos/src/screens/intro_screen.dart';
import 'package:promos/src/screens/loading_init_app_page.dart';
import 'package:promos/src/screens/login_page.dart';
import 'package:promos/src/screens/nuevo_ticket.dart';
import 'package:promos/src/screens/register_success.dart';
import 'package:promos/src/screens/turno_result.dart';
import 'package:promos/src/screens/admin_turno.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import 'components/qr_scan.dart';
import 'components/responsesSOAP/login_result.dart';
import 'components/responsesSOAP/ticket_result.dart';

class MyApp extends StatefulWidget {
  MyApp();
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  var _initialized;
  String _deviceToken = "";
  // bool _error;
  @override
  void initState() {
    _initialized = true;
    // _error = false;
    print(
        "----------------------------------------------------Iniciando plicacion 2 ----------------------------------------------------");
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
            localizationsDelegates: [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate
            ],
            supportedLocales: [const Locale('en'), const Locale('es')],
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
                        : LoadingInitAppPage();
                  case "/home":
                    LoginResult? loginResponse = settings.arguments as LoginResult?;
                    return HomePage(loginResponse);
                  case "/introduction":
                    LoginResult? loginResponse =
                        settings.arguments as LoginResult?;
                    return IntroScreen(loginResponse!);
                  case "/editBeneficiarioCorrect":
                    return EditBeneficiarioCorrect();
                  case "/bankSuccesScreen":
                    return AccountBankSuccessScreen();
                  case "/registerSuccess":
                    return RegisterSuccess();
                  case "/loadingInitApp":
                    return LoadingInitAppPage();
                  case ("/nuevoTicket"):
                    return NuevoTicket();
                  case ("/adminTurno"):
                    return AdminTurno();
                  case ("/getTurno"):
                    return GetTurno();
                  case ("/abrirTurno"):
                    return AbrirTurno();
                  case ("/turnoResultado"):
                    Map? args = settings.arguments as Map?;
                    return TurnoResult(args!["succes"], args["action"]);
                  case ("/imprimirTicket"):
                    CreateNewTicketResult createNewTicketResult = settings.arguments as CreateNewTicketResult;
                    return ImprimirTicket(createNewTicketResult);
                  case ("/pagarTicket"):
                    return QrScan();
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
