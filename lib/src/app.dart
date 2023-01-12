import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:promos/src/components/contratacion_arguments.dart';
import 'package:promos/src/components/entities/envio.dart';
import 'package:promos/src/components/entities/factura.dart';
import 'package:promos/src/components/requests/transferencia_request.dart';
import 'package:promos/src/components/responses/response_generic.dart';
import 'package:promos/src/components/util.dart';
import 'package:promos/src/providers/temaProvider.dart';
import 'package:promos/src/screens/abrir_turno.dart';
import 'package:promos/src/screens/account_bank_success_screen.dart';
import 'package:promos/src/screens/account_evaluation.dart';
import 'package:promos/src/screens/add_cuenta_bancaria.dart';
import 'package:promos/src/screens/add_cuentabancaria_beneficiario.dart';
import 'package:promos/src/screens/admin_beneficiarios.dart';
import 'package:promos/src/screens/admin_cuentas_beneficiario.dart';
import 'package:promos/src/screens/admin_cuentas_cliente.dart';
import 'package:promos/src/screens/amount_page.dart';
import 'package:promos/src/screens/cash_pickup_page.dart';
import 'package:promos/src/screens/codigo_cobro_page.dart';
import 'package:promos/src/screens/confirm_page.dart';
import 'package:promos/src/screens/contact_page.dart';
import 'package:promos/src/screens/contacts_success_screen.dart';
import 'package:promos/src/screens/contratacion_cuenta_confirm_page.dart';
import 'package:promos/src/screens/contratacion_paymethod_page.dart';
import 'package:promos/src/screens/cvv_page.dart';
import 'package:promos/src/screens/edit_beneficiario_correct.dart';
import 'package:promos/src/screens/envio_error_page.dart';
import 'package:promos/src/screens/envio_success_page.dart';
import 'package:promos/src/screens/get_turno.dart';
import 'package:promos/src/screens/history_page.dart';
import 'package:promos/src/screens/home_page.dart';
import 'package:promos/src/screens/imprimir_ticket.dart';
import 'package:promos/src/screens/intro_screen.dart';
import 'package:promos/src/screens/loading_init_app_page.dart';
import 'package:promos/src/screens/login_page.dart';
import 'package:promos/src/screens/new_password_page.dart';
import 'package:promos/src/screens/nuevo_ticket.dart';
import 'package:promos/src/screens/paymethods_page.dart';
import 'package:promos/src/screens/receipt_page.dart';
import 'package:promos/src/screens/register.dart';
import 'package:promos/src/screens/register_beneficiario_data.dart';
import 'package:promos/src/screens/register_beneficiario_page.dart';
import 'package:promos/src/screens/register_success.dart';
import 'package:promos/src/screens/reset_password_page.dart';
import 'package:promos/src/screens/select_cuenta_beneficiario.dart';
import 'package:promos/src/screens/transfer_details_page.dart';
import 'package:promos/src/screens/turno_result.dart';
import 'package:promos/src/screens/verifyCode_page.dart';
import 'package:promos/src/screens/admin_turno.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import 'components/entities/beneficiario.dart';
import 'components/qr_scan.dart';
import 'components/responsesSOAP/login_result.dart';
import 'components/responsesSOAP/ticket_result.dart';
import 'components/verifyCode_arguments.dart';

class MyApp extends StatefulWidget {
  MyApp();
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  var _initialized;
  String _deviceToken = "volaris";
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
                textTheme: GoogleFonts.openSansTextTheme(),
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
                  case "/history":
                    return HistoryPage();
                  case "/amount":
                    Envio? envio = settings.arguments as Envio?;
                    return AmountPage(envio!);
                  case "/cashPickup":
                    Envio? envio = settings.arguments as Envio?;
                    return CashPickupPage(envio!);
                  case "/contact":
                    return ContactPage();
                  case "/confirm":
                    Envio? envio = settings.arguments as Envio?;
                    return ConfirmPage(envio!);
                  case "/envioSuccess":
                    TransferenciaRequest? transferenciaResponse =
                        settings.arguments as TransferenciaRequest?;
                    return EnvioSuccessPage(transferenciaResponse!);
                  case "/envioError":
                    ResponseGeneric? responseGeneric =
                        settings.arguments as ResponseGeneric?;
                    return EnvioErrorPage(responseGeneric!);
                  case "/paymethods":
                    Envio? envio = settings.arguments as Envio?;
                    return PaymethodsPage(envio!);
                  case "/register":
                    return RegisterPage();
                  case "/verifyCode":
                    VerifyCodeArguments? verifyCodeArguments =
                        settings.arguments as VerifyCodeArguments?;
                    return VerifyCodePage(verifyCodeArguments!);
                  case "/registerBeneficiario":
                    var from = settings.arguments;
                    return RegisterBeneficiarioPage(from);
                  case "/adminCuentasCliente":
                    return AdminCuentasCliente();
                  case "/addCuentaBancaria":
                    var from = settings.arguments;
                    return AddCuentaBancaria(from);
                  case "/adminBeneficiarios":
                    return AdminBeneficiarios();
                  case "/cuentasBeneficiario":
                    Beneficiario? beneficiario =
                        settings.arguments as Beneficiario?;
                    return AdminCuentasBeneficiario(beneficiario!);
                  case "/addCuentaBancariaBeneficiario":
                    Map? args = settings.arguments as Map?;
                    return AddCuentaBancariaBeneficiario(
                        args!["beneficiario"], args["from"]);
                  case "/resetPassword":
                    return ResetPassword();
                  case "/newPassword":
                    int? telefono = settings.arguments as int?;
                    return NewPasswordPage(telefono!);
                  case "/introduction":
                    LoginResult? loginResponse =
                        settings.arguments as LoginResult?;
                    return IntroScreen(loginResponse!);
                  case "/editBeneficiarioCorrect":
                    return EditBeneficiarioCorrect();
                  case "/contactoSuccess":
                    Map? args = settings.arguments as Map?;
                    return ContactsSuccessScreen(
                        args!["beneficiario"], args["from"]);
                  case "/bankSuccesScreen":
                    return AccountBankSuccessScreen();
                  case "/selectCuentaBeneficiario":
                    Envio? envio = settings.arguments as Envio?;
                    return SelectCuentaBeneficiario(envio!);
                  case "/contratacionCuentaConfirm":
                    ContratacionArguments? contratacionArguments =
                        settings.arguments as ContratacionArguments?;
                    return ContratacionCuentaConfirm(contratacionArguments!);
                  case "/registerSuccess":
                    return RegisterSuccess();
                  case "/registerBeneficiarioData":
                    ContratacionArguments? contratacionArguments =
                        settings.arguments as ContratacionArguments?;
                    return RegisterBeneficiarioData(contratacionArguments!);
                  case "/contratacionPaymethod":
                    ContratacionArguments? contratacionArguments =
                        settings.arguments as ContratacionArguments?;
                    return ContratacionPaymethodPage(contratacionArguments!);
                  case "/cvv":
                    Map? args = settings.arguments as Map?;
                    return CVVPage(
                        args!["envioRequest"], args["contratacionArguments"]);
                  case "/accountEvaluation":
                    Map? args = settings.arguments as Map?;
                    return AccountEvaluation(
                        args!["rechazado"], args["clienteRegister"]);
                  case "/loadingInitApp":
                    return LoadingInitAppPage();
                  case "/codigoCobro":
                    Map? args = settings.arguments as Map?;
                    return CodigoCobroPage(args!["transfer"]);
                  case "/receipt":
                    String? idTransferencia = settings.arguments as String?;
                    return ReceiptPage(idTransferencia!);
                  case ("/transferDetails"):
                    Factura? factura = settings.arguments as Factura?;
                    return TransferDetailsPage(factura!);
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
