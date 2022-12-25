import 'package:flutter/material.dart';
import 'package:promos/src/components/entities/cliente_register.dart';
import 'package:sizer/sizer.dart';
import '../constants.dart';
import 'footer.dart';
import 'models/button_green_icon_model.dart';
import 'models/container_main_model.dart';

class AccountEvaluation extends StatelessWidget {
  final ClienteRegister clienteRegister;
  final bool rechazado;
  AccountEvaluation(this.rechazado, this.clienteRegister);
  @override
  Widget build(BuildContext context) {
    return Stack(alignment: Alignment.center, children: <Widget>[
      Container(decoration: kColorBodyScreen),
      Scaffold(
          backgroundColor: Colors.transparent,
          body: Center(
              child: FractionallySizedBox(
                  widthFactor: 1.00, // between 0 and 1
                  heightFactor: 1.00,
                  alignment: Alignment.topCenter,
                  child: _getBody(context))),
          persistentFooterButtons: [Footer(false)])
    ]);
  }

  Widget _getBody(BuildContext context) {
    return Column(
      children: [
        SingleChildScrollView(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
              ContainerMainModel(
                titleScreen: "Evaluación de cuenta",
                titleBodyScreen: '',
              ),
              Container(
                  width: 100.0.w,
                  height: 15.0.h,
                  margin: EdgeInsets.only(top: 10.0.h, bottom: 5.0.h),
                  decoration: BoxDecoration(
                      image: DecorationImage(
                          image: AssetImage(rechazado
                              ? "assets/images/pulgar_error.png"
                              : "assets/images/wait.png"),
                          fit: BoxFit.fitHeight))),
              Container(
                  child: Text(
                      rechazado
                          ? "Sus documentos han sido rechazados."
                          : "Sus documentos aún estan en proceso de evaluación y una vez aprobados podrá entrar a su cuenta.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14.0.sp,
                        color: kColorWhite,
                        fontWeight: FontWeight.bold,
                      )),
                  margin: EdgeInsets.only(
                      bottom: 3.0.h, left: 15.0.w, right: 15.0.w))
            ])),
        Expanded(
            child: Container(
                margin: EdgeInsets.only(bottom: 1.0.h),
                child: Align(
                    alignment: FractionalOffset.bottomCenter,
                    child: Column(
                      children: [
                        if (rechazado)
                          ButtonGreenIconModel(
                              textButton: "CARGAR NUEVOS DOCUMENTOS",
                              iconButton: Icons.upload_file,
                              onPressedButton: () => Navigator.of(context)
                                  .pushNamed("/uploadDocuments",
                                      arguments: clienteRegister)),
                        ButtonGreenIconModel(
                          textButton: "SALIR",
                          iconButton: Icons.home,
                          onPressedButton: () => Navigator.of(context)
                              .pushNamedAndRemoveUntil(
                                  '/', (Route<dynamic> route) => false),
                        ),
                      ],
                    ))))
      ],
    );
  }
}
