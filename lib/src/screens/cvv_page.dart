import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:promos/src/components/contratacion_arguments.dart';
import 'package:promos/src/components/entities/envio.dart';
import 'package:promos/src/components/util.dart';
import 'package:promos/src/screens/models/button_green_model.dart';
import 'package:sizer/sizer.dart';
import '../constants.dart';
import 'footer.dart';
import 'models/appBarModel.dart';
import 'models/container_main_model.dart';

class CVVPage extends StatefulWidget {
  final Envio envio;
  final ContratacionArguments contratacionArguments;
  CVVPage(this.envio, this.contratacionArguments);
  @override
  _CVVPageState createState() =>
      _CVVPageState(this.envio, this.contratacionArguments);
}

class _CVVPageState extends State<CVVPage> {
  late Envio envio;
  late ContratacionArguments contratacionArguments;
  late GlobalKey<FormState> _formKey;
  late bool _codeEmpty;
  late FocusNode codeFocus;

  _CVVPageState(this.envio, this.contratacionArguments);

  @override
  void initState() {
    _formKey = GlobalKey<FormState>();
    _codeEmpty = false;
    codeFocus = new FocusNode();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Container(decoration: kColorBodyScreen),
        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBarModel(
            title: envio != null ? "ENVÍO" : "TARJETAS",
            iconAppBar: Icons.swap_horiz,
            description: '',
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
          ContainerMainModel(
            titleScreen: envio != null
                ? "Paso 4/5: Cuenta de origen"
                : "Contratación de cuenta",
            titleBodyScreen: '',
          ),
          Container(
            height: 56.0.h,
            child: Column(
              children: <Widget>[
                Expanded(child: _getCard(context)),
              ],
            ),
          ),
          ButtonGreenModel(
              textButton: "SIGUIENTE",
              onPressedButton: () => _gotoConfirmPage(context),
              loading: false)
        ],
      ),
    );
  }

  Widget _getCard(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        child: Column(
          children: <Widget>[
            Container(
              margin: EdgeInsets.only(top: 3.0.h, bottom: 1.0.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsets.only(right: 5.0.w),
                    child: FaIcon(
                      Util.getIconTipoTarjeta(envio != null
                          ? envio.cuentaEnvio!.tipoTarjetaBean!.idtipoTarjeta
                          : contratacionArguments
                              .cuentaPago.tipoTarjetaBean!.idtipoTarjeta),
                      color: kColorWhite,
                      size: 10.0.w,
                    ),
                  ),
                  Text(
                    (envio != null
                        ? envio.cuentaEnvio!.bancoBean!.banco
                        : contratacionArguments.cuentaPago.bancoBean!.banco +
                            " " +
                            Util.mascaraCuenta(envio != null
                                ? envio.cuentaEnvio!.cuenta
                                : contratacionArguments.cuentaPago.cuenta)),
                    style: TextStyle(
                        fontSize: 11.0.sp,
                        color: kColorWhite,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            Form(
              key: _formKey,
              child: Container(
                  child: TextFormField(
                    obscureText: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        setState(() {
                          _codeEmpty = true;
                          FocusScope.of(context).requestFocus(this.codeFocus);
                        });
                        return "Código obligatorio";
                      } else {
                        setState(() {
                          _codeEmpty = false;
                        });
                      }
                      return null;
                    },
                    focusNode: this.codeFocus,
                    onSaved: (value) {
                      _codeEmpty = false;
                      // envioRequest != null
                      //     ? envioRequest.cvv = value.trim()
                      //     : contratacionArguments.cvv = value.trim();
                    },
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      LengthLimitingTextInputFormatter(3),
                      FilteringTextInputFormatter.digitsOnly
                    ],
                    style: TextStyle(fontSize: 11.0.sp),
                    decoration: InputDecoration(
                        focusedErrorBorder: OutlineInputBorder(
                          borderSide:
                              BorderSide(color: kColorWrongField, width: 2.0),
                        ),
                        errorStyle: TextStyle(
                            fontSize: 10.0.sp, color: kColorWrongField),
                        errorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: kColorWrongField, width: 2.0)),
                        contentPadding: EdgeInsets.only(
                            left: 3.0.w, top: 1.0.h, bottom: 1.0.h),
                        fillColor: kColorWhite,
                        filled: true,
                        hintText: "*Código de seguridad (CVV)",
                        hintStyle: TextStyle(
                          fontSize: 11.0.sp,
                          color: kColorDarkGray,
                        ),
                        suffixIcon: Padding(
                            padding: EdgeInsets.only(right: 3.3.w),
                            child: Icon(
                              FontAwesomeIcons.creditCard,
                              color: _codeEmpty
                                  ? kColorWrongField
                                  : kColorDarkBlue,
                              size: 6.0.w,
                            ))),
                  ),
                  margin: EdgeInsets.only(
                      bottom: 4.0.h, top: 1.0.h, right: 8.0.w, left: 8.0.w)),
            ),
            Container(
              width: 60.0.w,
              child: Center(
                child: Text(
                  '¿Qué  es el CVV?',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 11.0.sp, color: kColorWhite),
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: 2.0.h),
              width: 70.0.w,
              child: Center(
                child: Text(
                  "CVV o CVC es un código de 3 o 4 números situado en el reverso de la tarjeta.",
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 8.0.sp, color: kColorWhite),
                ),
              ),
            ),
            Container(
              height: 20.0.h,
              width: 70.0.w,
              margin: EdgeInsets.only(top: 1.0.h),
              decoration: BoxDecoration(
                  image: DecorationImage(
                image: AssetImage("assets/images/CVVhelp.png"),
                fit: BoxFit.fitWidth,
              )),
            )
          ],
        ),
      ),
    );
  }

  _gotoConfirmPage(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState?.save();
      if (envio != null)
        Navigator.of(context).pushNamed('/confirm', arguments: envio);
      else
        Navigator.of(context).pushNamed('/contratacionCuentaConfirm',
            arguments: contratacionArguments);
    }
  }
}
