import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:promos/src/components/contratacion_arguments.dart';
import 'package:promos/src/components/requests/document_request.dart';
import 'package:promos/src/components/requests/upload_documents_request.dart';
import 'package:promos/src/components/responses/response_generic.dart';
import 'package:promos/src/components/services/upload_documents_service.dart';
import 'package:promos/src/components/util.dart';
import 'package:promos/src/screens/models/button_green_model.dart';
import 'package:http/http.dart';
import 'package:path/path.dart';
import 'package:sizer/sizer.dart';

import '../constants.dart';
import 'confirmation_screen.dart';
import 'footer.dart';
import 'models/appBarModel.dart';
import 'models/container_main_model.dart';

class ContratacionCuentaConfirm extends StatefulWidget {
  final ContratacionArguments contratacionArguments;

  ContratacionCuentaConfirm(this.contratacionArguments);

  @override
  _ContratacionCuentaConfirmState createState() =>
      _ContratacionCuentaConfirmState(this.contratacionArguments);
}

class _ContratacionCuentaConfirmState extends State<ContratacionCuentaConfirm> {
  ContratacionArguments contratacionArguments;
  late bool _loading;
  var onPressedCarga;
  late bool addSuccess;

  _ContratacionCuentaConfirmState(this.contratacionArguments);

  @override
  void initState() {
    _loading = false;
    addSuccess = false;

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (!_loading) {
      onPressedCarga = () => _confirmContratacion(context);
    } else {
      onPressedCarga = null;
    }
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Container(decoration: kColorBodyScreen),
        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBarModel(
            title: "TARJETAS",
            description: "Administra tus tarjetas",
            iconAppBar: Icons.credit_card,
          ),
          body: Center(
            child: FractionallySizedBox(
              widthFactor: 1.00, // between 0 and 1
              heightFactor: 1.00,
              alignment: Alignment.topCenter,
              child: addSuccess ? _getBodySuccess(context) : _getBody(context),
            ),
          ),
          persistentFooterButtons: [Footer(true)],
        )
      ],
    );
  }

  Widget _getBodySuccess(BuildContext context) {
    return ConfirmationScreen(
        titleScreen: "Contratación de cuenta",
        titleBodyScreen: "Solicita aquí tu cuenta bancaria",
        bodyTitleInformation:
            "Solicitud exitosa. Espere a que se valide su información.",
        bodyInformation: "¿Qué desea hacer?",
        onPressedFirstButton: () {
          Navigator.of(context).popAndPushNamed("/home");
        },
        textFirstButton: "IR AL MENÚ PRINCIPAL",
        iconFirstButton: Icons.home,
        onPressedSecondButton: () {
          Navigator.of(context).popAndPushNamed("/adminCuentasCliente");
        },
        textSecondButton: "VOLVER A SECCIÓN DE TARJETAS",
        iconSecondButton: Icons.payment);
  }

  Widget _getBody(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: <Widget>[
          ContainerMainModel(
              titleScreen: "Contratación de cuenta",
              titleBodyScreen: "Solicita aquí tu cuenta bancaria"),
          Container(
            height: 56.0.h,
            child: Column(
              children: <Widget>[
                Expanded(
                  child: _getBodyCard(context),
                ),
              ],
            ),
          ),
          ButtonGreenModel(
              textButton:
                  _loading ? "PAGANDO..." : "RELIZAR PAGO DE CONTRATACIÓN",
              onPressedButton: onPressedCarga,
              loading: _loading)
        ],
      ),
    );
  }

  Widget _getBodyCard(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        margin: EdgeInsets.only(left: 6.6.w, right: 6.6.w),
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.only(top: 2.5.h, bottom: 1.0.h),
              child: Text(
                "Resumen de tu transacción",
                style: TextStyle(
                    fontSize: 14.0.sp,
                    color: kColorWhite,
                    fontWeight: FontWeight.bold),
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: 0.5.h),
              child: Text(
                "MONTO DE PAGO",
                style: TextStyle(
                  color: kColorDarkGray,
                  fontWeight: FontWeight.bold,
                  fontSize: 7.0.sp,
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: 1.0.h),
              child: TextFormField(
                initialValue: "\$15.00 USD",
                enabled: false,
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
              margin: EdgeInsets.only(top: 1.5.h),
              child: Column(
                children: [
                  Text(
                    "DESDE",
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
              margin: EdgeInsets.only(top: 1.0.h),
              child: TextFormField(
                initialValue: (contratacionArguments.cuentaPago
                                .tiposCuentabancaria?.idTipocuentabancaria ==
                            1
                        ? "CLABE"
                        : contratacionArguments
                            .cuentaPago.tipoTarjetaBean!.nombre) +
                    " " +
                    Util.mascaraCuenta(contratacionArguments.cuentaPago.cuenta),
                enabled: false,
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
              margin: EdgeInsets.only(top: 1.5.h),
              child: Column(
                children: [
                  Text(
                    "INGRESE UN CONCEPTO",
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
              margin: EdgeInsets.only(top: 1.0.h),
              child: TextFormField(
                initialValue: "Pago por contración de cuenta bancaria",
                enabled: false,
                style: TextStyle(
                    fontSize: 10.0.sp,
                    color: kColorDarkGray,
                    fontWeight: FontWeight.bold),
                decoration: InputDecoration(
                  contentPadding:
                      EdgeInsets.only(left: 3.0.w, top: 0.5.h, bottom: 0.5.h),
                  fillColor: kColorWhite,
                  filled: true,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmContratacion(BuildContext context) async {
    setState(() => _loading = true);
    List<DocumentRequest> documentos = [];
    for (var i = 0;
        i < widget.contratacionArguments.typeDocuments.length;
        i++) {
      DocumentRequest document = new DocumentRequest(
          widget.contratacionArguments.typeDocuments[i].clave,
          base64Encode(widget.contratacionArguments.cameraArguments[i].image
              .readAsBytesSync()),
          extension(widget.contratacionArguments.cameraArguments[i].image.path),
          null);
      documentos.add(document);
      //print(document.toString());
    }
    RequestUploadDocuments requestUploadDocuments = new RequestUploadDocuments(
        widget.contratacionArguments.beneficiario.folioIne, documentos);
    UploadDocumentsService uploadDocumentsService =
        new UploadDocumentsService();

    Response? response = await uploadDocumentsService
        .uploadDocumentsBeneficiario(requestUploadDocuments);

    if (response != null) {
      ResponseGeneric? responseGeneric =
          ResponseGeneric.fromJson(jsonDecode(Util.utf8convert(response.body)));
      if (responseGeneric?.status == "true") {
        setState(() => _loading = false);
        setState(() {
          _loading = false;
          addSuccess = true;
        });
      } else {
        setState(() => _loading = false);
        //print("algo salio mal con la carga de imagenes");
        //print(responseGeneric.message);
        Util.showAlertDialog(context, "Error", responseGeneric!.message);
      }
    } else {
      setState(() => _loading = false);
      Util.showServiceNotAvailable(context);
    }
  }
}
