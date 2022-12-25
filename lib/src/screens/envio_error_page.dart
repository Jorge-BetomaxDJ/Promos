import 'package:flutter/material.dart';
import 'package:promos/src/components/responses/response_generic.dart';
import 'package:promos/src/constants.dart';
import 'package:sizer/sizer.dart';

import 'footer.dart';
import 'models/appBarModel.dart';
import 'models/button_green_icon_model.dart';
import 'models/container_main_model.dart';

class EnvioErrorPage extends StatefulWidget {
  final ResponseGeneric responseGeneric;
  EnvioErrorPage(this.responseGeneric, {Key? key}) : super(key: key);
  @override
  _EnvioErrorPageState createState() =>
      _EnvioErrorPageState(this.responseGeneric);
}

class _EnvioErrorPageState extends State<EnvioErrorPage> {
  ResponseGeneric responseGeneric;
  _EnvioErrorPageState(this.responseGeneric);
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Container(
          decoration: BoxDecoration(color: Color(0xff2e3a59)),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBarModel(
            title: "ENVÍO",
            // description: "Realiza envíos de dinero",
            iconAppBar: Icons.swap_horiz, description: '',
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
          getBodyCard(context),
        ],
      ),
    );
  }

  Widget getBodyCard(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: <Widget>[
          ContainerMainModel(
            titleScreen: "Envío de dinero",
            titleBodyScreen: '',
          ),
          Container(
            width: 100.0.w,
            height: 15.0.h,
            margin: EdgeInsets.only(top: 3.5.h, bottom: 2.0.h),
            decoration: BoxDecoration(
              image: DecorationImage(
                  image: AssetImage("assets/images/pulgar_error.png"),
                  fit: BoxFit.fitHeight),
            ),
          ),
          Container(
            child: Text(
              "ERROR",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11.0.sp,
                color: kColorWhite,
                fontWeight: FontWeight.bold,
              ),
            ),
            margin: EdgeInsets.only(left: 15.0.w, right: 15.0.w),
          ),
          Container(
            child: Text(
              "Hubo un error al procesar su pago.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11.0.sp,
                color: kColorWhite,
              ),
            ),
            margin: EdgeInsets.only(left: 15.0.w, right: 15.0.w),
          ),
          Container(
            child: Text(
              "Detalles:",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11.0.sp,
                color: kColorWhite,
                fontWeight: FontWeight.bold,
              ),
            ),
            margin: EdgeInsets.only(left: 15.0.w, right: 15.0.w, top: 3.0.h),
          ),
          Container(
            child: Text(
              responseGeneric.message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11.0.sp,
                color: kColorWhite,
              ),
            ),
            margin: EdgeInsets.only(left: 15.0.w, right: 15.0.w),
          ),
          Container(
            child: Text(
              "¿Qué desea hacer?",
              style: TextStyle(
                fontSize: 14.0.sp,
                color: kColorWhite,
                fontWeight: FontWeight.bold,
              ),
            ),
            margin: EdgeInsets.only(bottom: 2.0.h, top: 1.0.h),
          ),
          ButtonGreenIconModel(
            textButton: "IR AL MENÚ PRINCIPAL",
            iconButton: Icons.home,
            onPressedButton: () =>
                Navigator.of(context).popAndPushNamed('/home'),
          ),
          ButtonGreenIconModel(
            textButton: "VOLVER A SECCIÓN DE ENVÍOS",
            iconButton: Icons.swap_horiz,
            onPressedButton: () =>
                Navigator.of(context).popAndPushNamed('/contact'),
          ),
        ],
      ),
    );
  }
}
