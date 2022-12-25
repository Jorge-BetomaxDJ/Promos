import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:promos/src/components/requests/transferencia_request.dart';
import 'package:promos/src/components/services/envio_service.dart';
import 'package:promos/src/components/util.dart';
import 'package:sizer/sizer.dart';

import '../constants.dart';
import 'footer.dart';
import 'models/appBarModel.dart';
import 'models/button_green_icon_model.dart';
import 'models/container_main_model.dart';

class EnvioSuccessPage extends StatefulWidget {
  final TransferenciaRequest transferenciaResponse;
  EnvioSuccessPage(this.transferenciaResponse, {Key? key}) : super(key: key);
  @override
  _EnvioSuccessPageState createState() =>
      _EnvioSuccessPageState(this.transferenciaResponse);
}

class _EnvioSuccessPageState extends State<EnvioSuccessPage> {
  late TransferenciaRequest transferenciaResponse;
  late bool _loading;

  _EnvioSuccessPageState(this.transferenciaResponse);

  @override
  void initState() {
    _loading = false;
    super.initState();
  }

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
                  image: AssetImage("assets/images/pulgar_confirmacion.png"),
                  fit: BoxFit.fitHeight),
            ),
          ),
          Container(
            child: Text(
              "Envó de dinero exitoso",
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
            margin: EdgeInsets.only(top: 1.5.h),
            child: Column(
              children: [
                Text(
                  "FOLIO",
                  style: TextStyle(
                    color: kColorDarkGray,
                    fontWeight: FontWeight.bold,
                    fontSize: 7.0.sp,
                  ),
                ),
              ],
            ),
          ),
          Container(
            margin: EdgeInsets.only(
                top: 1.0.h, left: 6.6.w, right: 6.6.w, bottom: 2.0.h),
            child: TextFormField(
              initialValue: transferenciaResponse.envio?.folio,
              enabled: false,
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 10.0.sp,
                  color: kColorDarkBlue,
                  fontWeight: FontWeight.bold),
              decoration: InputDecoration(
                contentPadding:
                    EdgeInsets.only(left: 3.0.w, top: 0.5.h, bottom: 0.5.h),
                fillColor: kColorWhite,
                filled: true,
              ),
            ),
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
            margin: EdgeInsets.only(bottom: 1.0.h),
          ),
          if (transferenciaResponse == "cash-pickup")
            Container(
                margin: EdgeInsets.only(left: 8.0.w, right: 8.0.w),
                child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.only(
                          top: 1.0.h, bottom: 1.0.h, left: 6.6.w, right: 6.6.w),
                      primary: Color(0xff02a7e2),
                    ),
                    onPressed: () => _goto_codigoCobro(context),
                    child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Text(
                            "VER CÓDIGO DE COBRO",
                            style: TextStyle(
                                fontSize: 10.0.sp,
                                fontWeight: FontWeight.bold,
                                color: kColorWhite),
                          ),
                          _loading
                              ? Container(
                                  height: 20,
                                  width: 20,
                                  margin: const EdgeInsets.only(left: 20),
                                  child: CircularProgressIndicator(
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                          kColorDarkBlue)),
                                )
                              : Icon(
                                  Icons.receipt_long,
                                  size: 7.0.w,
                                ),
                        ]))),
          if (transferenciaResponse != "cash-pickup")
            Container(
                margin: EdgeInsets.only(left: 8.0.w, right: 8.0.w, top: 1.5.h),
                child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.only(
                          top: 1.0.h, bottom: 1.0.h, left: 6.6.w, right: 6.6.w),
                      primary: Color(0xff02a7e2),
                    ),
                    onPressed: () => goReceipt(context),
                    child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Text(
                            "VER RECIBO",
                            style: TextStyle(
                                fontSize: 10.0.sp,
                                fontWeight: FontWeight.bold,
                                color: kColorWhite),
                          ),
                          Icon(
                            Icons.receipt,
                            size: 7.0.w,
                          ),
                        ]))),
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

  // ignore: non_constant_identifier_names
  Future<void> _goto_codigoCobro(BuildContext context) async {
    setState(() => _loading = true);
    String? token = await Util.storage.read(key: "token");
    EnvioService envioService = new EnvioService();

    Response? response = await envioService.getTransferenciaPangea(
        token!, transferenciaResponse.envio!.folio!);
    if (response != null) {
      //print(response.body);
      setState(() => _loading = false);
      print("Response transferencia: ");

      Util.showAlertDialog(context, "Envio en proceso",
          "Su transferencia se encuentra en proceso, por favor intente mas tarde");
    } else {
      setState(() => _loading = false);
      Util.showServiceNotAvailable(context);
    }
  }

  goReceipt(BuildContext context) async {
    Navigator.of(context)
        .pushNamed('/receipt', arguments: transferenciaResponse);
  }
}
