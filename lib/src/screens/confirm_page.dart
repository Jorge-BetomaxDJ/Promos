import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:promos/src/components/entities/cliente.dart';
import 'package:promos/src/components/entities/envio.dart';
import 'package:promos/src/components/requests/transferencia_request.dart';
import 'package:promos/src/components/responses/response_generic.dart';
import 'package:promos/src/components/services/envio_service.dart';
import 'package:promos/src/screens/models/appBarModel.dart';
import 'package:promos/src/screens/models/button_green_model.dart';
import 'package:promos/src/screens/models/confirm_%20data_model.dart';
import 'package:promos/src/screens/models/container_main_model.dart';
import 'package:promos/src/components/util.dart';
import 'package:http/http.dart';
import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:promos/src/constants.dart';
import '../constants.dart';
import 'footer.dart';
import 'dart:developer' as dev;

class ConfirmPage extends StatefulWidget {
  final Envio envio;
  ConfirmPage(this.envio, {Key? key}) : super(key: key);
  @override
  _ConfirmPageState createState() => _ConfirmPageState(this.envio);
}

class _ConfirmPageState extends State<ConfirmPage> {
  late GlobalKey<FormState> _formKey;
  Envio envio;
  late String _concepto;
  late bool _loading;
  var onPressedEnviar;
  late FocusNode conceptoFocus;

  _ConfirmPageState(this.envio);

  @override
  void initState() {
    _formKey = GlobalKey<FormState>();
    _concepto = "";
    _loading = false;
    conceptoFocus = new FocusNode();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (!_loading) {
      onPressedEnviar = () => _sendMoney(context);
    } else {
      onPressedEnviar = null;
    }
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Container(
          decoration: kColorBodyScreen,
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
          //bottomNavigationBar: BottomAppBar(
          //   color: Colors.transparent, elevation: 0, child: Footer()),
          persistentFooterButtons: [Footer(true)],
        )
      ],
    );
  }

  Widget _getBody(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: <Widget>[
          ContainerMainModel(
            titleScreen: "Paso 5/5: Confirmación",
            titleBodyScreen: '',
          ),
          Container(
            margin: EdgeInsets.only(top: 1.5.h, bottom: 1.0.h),
            child: Text(
              "Resúmen de tu transacción",
              style: TextStyle(
                  fontSize: 14.0.sp,
                  color: kColorWhite,
                  fontWeight: FontWeight.bold),
            ),
          ),
          Container(
            height: 47.0.h,
            child: Column(
              children: <Widget>[
                Expanded(child: getBodyCard(context)),
              ],
            ),
          ),
          ButtonGreenModel(
              textButton:
                  _loading ? "ENVIANDO..." : "CONFIRMAR ENVÍO DE DINERO",
              onPressedButton: onPressedEnviar,
              loading: _loading),
        ],
      ),
    );
  }

  Widget getBodyCard(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        margin: EdgeInsets.only(left: 6.6.w, right: 6.6.w),
        child: Column(
          children: <Widget>[
            ConfirmDataModel(
                title: "RECEPTOR",
                value: envio.beneficiario!.nombre +
                    " " +
                    envio.beneficiario!.apPaterno),
            if (envio != null) ConfirmDataModel(title: "", value: ""),
            ConfirmDataModel(
                title: "MONTO DE LA TRANSACCIÓN",
                value:
                    "\$${Util.numberFormatDoubleToString(envio.monto!)} USD"),
            ConfirmDataModel(title: "TARIFA DE TRANSFERENCIA", value: "\$ USD"),
            ConfirmDataModel(title: "TOTAL DE LA TRANSACCIÓN", value: "\$USD"),
            ConfirmDataModel(title: "TIPO DE CAMBIO", value: "\$1.00 USD = \$"),
            ConfirmDataModel(title: "TOTAL A RECIBIR", value: "\$"),
            ConfirmDataModel(
                title: "DESDE",
                value: Util.mascaraCuenta(envio.cuentaEnvio!.cuenta)),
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
            Form(
              key: _formKey,
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: Container(
                      margin: EdgeInsets.only(top: 1.0.h),
                      child: TextFormField(
                        enabled: !_loading,
                        onSaved: (value) {
                          _concepto = value!;
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            setState(() {
                              FocusScope.of(context)
                                  .requestFocus(this.conceptoFocus);
                            });
                            return "Concepto obligatorio";
                          }
                          return null;
                        },
                        focusNode: this.conceptoFocus,
                        style: TextStyle(
                            fontSize: 10.0.sp,
                            color: kColorDarkBlue,
                            fontWeight: FontWeight.bold),
                        inputFormatters: [
                          LengthLimitingTextInputFormatter(100),
                        ],
                        decoration: InputDecoration(
                            focusedErrorBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                  color: kColorWrongField, width: 2.0),
                            ),
                            errorStyle: TextStyle(
                                fontSize: 10.0.sp, color: kColorWrongField),
                            errorBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                    color: kColorWrongField, width: 2.0)),
                            fillColor: kColorWhite,
                            filled: true,
                            contentPadding: EdgeInsets.only(
                                left: 3.0.w, top: 0.5.h, bottom: 0.5.h),
                            hintText: "*Concepto: ",
                            hintStyle: TextStyle(
                                color: kColorDarkGray, fontSize: 10.0.sp)),
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Future<void> _sendMoney(BuildContext context) async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState?.save();
      setState(() => _loading = true);
      envio.concepto = _concepto;

      EnvioService envioService = new EnvioService();

      String? token = await Util.storage.read(key: "token");
      String? strC = await Util.storage.read(key: "cliente");
      Cliente? cliente = Cliente.fromJson(jsonDecode(strC!));
      //await Pangea.createSession(cliente.idPangea);

      TransferenciaRequest transferenciaRequest =
          new TransferenciaRequest(envio);

      dev.log(jsonEncode(transferenciaRequest));
      Response? response =
          await envioService.transferir(token!, transferenciaRequest);
      if (response != null) {
        print(response.body);
        Map jsonResponse = jsonDecode(Util.utf8convert(response.body));
        bool status = jsonResponse["status"] as bool;
        if (status) {
          dev.log(response.body);
          TransferenciaRequest transferenciaResponse =
              new TransferenciaRequest(Envio.fromJson(jsonResponse["envio"]));
          setState(() => _loading = false);
          Navigator.of(context)
              .pushNamed('/envioSuccess', arguments: transferenciaResponse);
        } else {
          ResponseGeneric? responseGeneric = ResponseGeneric.fromJson(
              jsonDecode(Util.utf8convert(response.body)));
          setState(() => _loading = false);
          Navigator.of(context)
              .pushNamed('/envioError', arguments: responseGeneric);
        }
      } else {
        setState(() => _loading = false);
        Util.showServiceNotAvailable(context);
      }
    }
  }
}
