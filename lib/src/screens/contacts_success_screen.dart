import 'package:flutter/material.dart';
import 'package:promos/src/components/entities/beneficiario.dart';
import 'package:promos/src/components/enums.dart';
import 'package:promos/src/screens/models/button_Green_Icon_model.dart';
import 'package:sizer/sizer.dart';
import 'package:promos/src/screens/footer.dart';
import 'package:promos/src/constants.dart';
import 'package:promos/src/screens/models/appBarModel.dart';
import 'package:url_launcher/url_launcher.dart';

import 'models/container_main_model.dart';

class ContactsSuccessScreen extends StatelessWidget {
  final Beneficiario beneficiario;
  final from;
  ContactsSuccessScreen(this.beneficiario, this.from);

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Container(
          decoration: kColorBodyScreen,
        ),
        Scaffold(
          backgroundColor: kScaffoldBackgroundColor,
          appBar: AppBarModel(
            title: "Contactos",
            description: "Administra tus contactos",
            iconAppBar: Icons.people,
          ),
          body: Center(
            child: FractionallySizedBox(
              widthFactor: 1.00, // between 0 and 1
              heightFactor: 1.00,
              alignment: Alignment.topCenter,
              child: SingleChildScrollView(
                child: Column(
                  children: <Widget>[
                    ContainerMainModel(
                      titleScreen: "Confirmación alta contacto",
                      titleBodyScreen: '',
                    ),
                    Container(
                      width: 100.0.w,
                      height: 15.0.h,
                      margin: EdgeInsets.only(top: 3.5.h, bottom: 2.0.h),
                      decoration: BoxDecoration(
                        image: DecorationImage(
                            image: AssetImage(
                                "assets/images/pulgar_confirmacion.png"),
                            fit: BoxFit.fitHeight),
                      ),
                    ),
                    Container(
                      child: Text(
                        "Alta de contacto registrada exitosamente.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 11.0.sp,
                            color: kColorWhite,
                            fontWeight: FontWeight.bold),
                      ),
                      margin: EdgeInsets.only(
                          bottom: 2.0.h, left: 15.0.w, right: 15.0.w),
                    ),
                    Container(
                      child: Text(
                        "¿Qué desea hacer?",
                        style: TextStyle(
                            fontSize: 14.0.sp,
                            color: kColorWhite,
                            fontWeight: FontWeight.bold),
                      ),
                      margin: EdgeInsets.only(bottom: 2.0.h),
                    ),
                    Container(
                      margin: EdgeInsets.only(
                        left: 10.0.w,
                        right: 10.0.w,
                        bottom: 2.0.h,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Column(
                            children: <Widget>[
                              ButtonTheme(
                                minWidth: 5.0.h,
                                height: 5.0.h,
                                child: TextButton(
                                  style: TextButton.styleFrom(
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(12.0),
                                        side: BorderSide(color: kColorWhite)),
                                  ),
                                  onPressed: () {
                                    _gotoAddCuentaBeneficiario(context);
                                  },
                                  child: Icon(
                                    Icons.credit_card,
                                    size: 5.0.w,
                                    color: kColorWhite,
                                  ),
                                ),
                              ),
                              Container(
                                margin: EdgeInsets.only(top: 1.0.h),
                                child: Text(
                                  "Dar de alta\n cuenta bancaria.",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontSize: 10.0.sp,
                                      color: kColorWhite,
                                      fontWeight: FontWeight.bold),
                                ),
                              )
                            ],
                          ),
                          SizedBox(
                            width: 18.0.w,
                          ),
                          Column(
                            children: <Widget>[
                              ButtonTheme(
                                minWidth: 5.0.h,
                                height: 5.0.h,
                                child: TextButton(
                                  style: TextButton.styleFrom(
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(12.0),
                                        side: BorderSide(color: kColorWhite)),
                                  ),
                                  onPressed: () {
                                    _gotoContratacion(context);
                                  },
                                  child: Icon(
                                    Icons.star,
                                    size: 5.0.w,
                                    color: kColorWhite,
                                  ),
                                ),
                              ),
                              Container(
                                margin: EdgeInsets.only(top: 1.0.h),
                                child: Text(
                                  "Contratar nueva\n cuenta bancaria.",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontSize: 10.0.sp,
                                      color: kColorWhite,
                                      fontWeight: FontWeight.bold),
                                ),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                    ButtonGreenIconModel(
                        textButton: "IR AL MENÚ PRINCIPAL",
                        iconButton: Icons.home,
                        onPressedButton: () =>
                            Navigator.of(context).pushNamed('/home')),
                    _getSecondBotton(context),
                  ],
                ),
              ),
            ),
          ),
          // bottomNavigationBar: BottomAppBar(
          //     color: Colors.transparent, elevation: 0, child: Footer()),
          persistentFooterButtons: [Footer(true)],
        ),
      ],
    );
  }

  Future<void> _gotoContratacion(BuildContext context) async {
    await canLaunch("https://fondeadora.com")
        ? await launch("https://fondeadora.com")
        : throw 'Could not launch';
  }
  /*
  void _gotoContratacion(BuildContext context) {
    ContratacionArguments contratacionArguments =
        new ContratacionArguments(null, null, beneficiario, null);
    Navigator.of(context).pushNamed('/registerBeneficiarioData',
        arguments: contratacionArguments);
  }
   */

  void _gotoAddCuentaBeneficiario(BuildContext context) {
    Navigator.of(context)
        .popAndPushNamed('/addCuentaBancariaBeneficiario', arguments: {
      "beneficiario": this.beneficiario,
      "from": RegistrarCuentaBeneficiario.flujoCrearContacto
    });
  }

  // ignore: missing_return
  _getSecondBotton(BuildContext context) {
    switch (from) {
      case RegistrarBeneficiario.flujoContactos:
        return ButtonGreenIconModel(
            textButton: "VOLVER A SECCIÓN DE CONTACTOS",
            iconButton: Icons.group,
            onPressedButton: () =>
                Navigator.of(context).pushNamed('/adminBeneficiarios'));
      case RegistrarBeneficiario.flujoEnvio:
        return ButtonGreenIconModel(
            textButton: "SEGUIR EN ENVÍO DE DINERO",
            iconButton: Icons.swap_horiz,
            onPressedButton: () => Navigator.of(context).pop());
    }
  }
}
