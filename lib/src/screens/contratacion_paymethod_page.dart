import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:promos/src/components/contratacion_arguments.dart';
import 'package:promos/src/components/entities/cuenta_bancaria.dart';
import 'package:promos/src/components/enums.dart';
import 'package:promos/src/components/services/cuenta_bancaria_service.dart';
import 'package:promos/src/components/util.dart';
import 'package:promos/src/screens/models/button_green_model.dart';
import 'package:http/http.dart';
import 'package:sizer/sizer.dart';
import '../constants.dart';
import 'footer.dart';
import 'models/appBarModel.dart';
import 'models/container_main_model.dart';

class ContratacionPaymethodPage extends StatefulWidget {
  final ContratacionArguments contratacionArguments;
  ContratacionPaymethodPage(this.contratacionArguments);
  @override
  _ContratacionPaymethodPageState createState() =>
      _ContratacionPaymethodPageState(this.contratacionArguments);
}

class _ContratacionPaymethodPageState extends State<ContratacionPaymethodPage> {
  late ContratacionArguments contratacionArguments;
  late List<CuentaBancaria> _cuentasBancarias;

  _ContratacionPaymethodPageState(this.contratacionArguments);

  @override
  void initState() {
    _getCuentasBancarias();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Container(
          decoration: BoxDecoration(
              image: DecorationImage(
                  image: AssetImage("assets/images/bitmap.png"),
                  colorFilter: new ColorFilter.mode(
                      Colors.white.withOpacity(0.95), BlendMode.dstATop),
                  fit: BoxFit.cover)),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBarModel(
            title: "TARJETAS",
            description: "Administra tus tarjetas",
            iconAppBar: Icons.swap_horiz,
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
            titleScreen: "Contratación de cuenta",
            titleBodyScreen: '',
          ),
          Container(
            margin: EdgeInsets.only(top: 1.5.h, bottom: 1.0.h),
            child: Text(
              "Realice el pago de contratación.",
              style: TextStyle(
                  fontSize: 14.0.sp,
                  color: kColorDarkBlue,
                  fontWeight: FontWeight.bold),
            ),
          ),
          Container(
            margin: EdgeInsets.only(top: 1.5.h, bottom: 1.0.h),
            child: Text(
              "Seleccione cuenta para el pago.",
              style: TextStyle(
                  fontSize: 14.0.sp,
                  color: kColorDarkBlue,
                  fontWeight: FontWeight.bold),
            ),
          ),
          Container(
            height: 44.0.h,
            child: Column(
              children: <Widget>[
                Expanded(child: _getCard(context)),
              ],
            ),
          ),
          ButtonGreenModel(
              textButton: "DAR DE ALTA NUEVO MÉTODO DE PAGO",
              onPressedButton: () => _goto_addCuentaBancaria(context),
              loading: false)
        ],
      ),
    );
  }

  Widget _getCard(BuildContext context) {
    return Column(
      children: <Widget>[
        Container(
          height: 44.0.h,
          width: MediaQuery.of(context).size.width,
          child: Column(
            children: <Widget>[_fillContent(context)],
          ),
        ),
      ],
    );
  }

  Widget _fillContent(BuildContext context) {
    if (_cuentasBancarias != null) {
      if (_cuentasBancarias.isNotEmpty) {
        return Expanded(
            child: ListView.separated(
          separatorBuilder: (context, index) => Divider(
            color: kColorWhite,
            thickness: 1,
          ),
          primary: false,
          padding: EdgeInsets.all(5.0.w),
          itemCount: _cuentasBancarias.length,
          itemBuilder: (context, index) => Padding(
              padding: EdgeInsets.all(2.0.w),
              child: _getPaymethods(
                  context, index) // Center(child: Text("Index $index")),
              ),
        ));
      } else {
        return Expanded(
            child: Container(
          margin: EdgeInsets.only(top: 5.0.h, left: 6.0.w, right: 6.0.w),
          child: Text(
            "No hay cuentas registradas, por favor agregue una nueva.",
            style: TextStyle(fontSize: 15.0.sp),
            textAlign: TextAlign.center,
          ),
        ));
      }
    } else {
      return Container(
        margin: EdgeInsets.only(top: 15.0.h),
        child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(kColorGreenButton)),
      );
    }
  }

  Widget _getPaymethods(BuildContext context, int index) {
    return InkWell(
      onTap: () => _goto_ConfirmPage(context, _cuentasBancarias[index]),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Container(
            width: 15.0.w,
            height: 6.0.h,
            decoration: BoxDecoration(
              image: DecorationImage(
                  image: AssetImage("assets/images/credit-card.png"),
                  fit: BoxFit.fitHeight),
            ),
          ),
          Container(
            width: 65.0.w,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  _cuentasBancarias[index].alias == null
                      ? (_cuentasBancarias[index]
                                  .tiposCuentabancaria
                                  ?.idTipocuentabancaria ==
                              1
                          ? "CUENTA DE BANCO"
                          : "TARJETA")
                      : _cuentasBancarias[index].alias,
                  style: TextStyle(
                      fontSize: 11.0.sp,
                      color: kColorDarkBlue,
                      fontWeight: FontWeight.bold),
                ),
                Row(
                  children: [
                    Text(
                      Util.mascaraCuenta(_cuentasBancarias[index].cuenta),
                      style: TextStyle(fontSize: 8.0.sp, color: kColorDarkGray),
                    ),
                  ],
                ),
                Text(
                  "BANCO ${_cuentasBancarias[index].bancoBean?.banco}",
                  style: TextStyle(fontSize: 8.0.sp, color: kColorDarkGray),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _getCuentasBancarias() async {
    CuentaBancariaService cuentaBancariaService = new CuentaBancariaService();
    String? token = await Util.storage.read(key: "token");
    Response? response = await cuentaBancariaService.getList(token!);
    //print(response.body);
    if (response?.statusCode == 200) {
      var cuentasBancariasObjsJson =
          jsonDecode(Util.utf8convert(response!.body)) as List;
      List<CuentaBancaria>? cuentaBancaria = cuentasBancariasObjsJson
          .map((e) => CuentaBancaria.fromJson(e))
          .cast<CuentaBancaria>()
          .toList();
      List<CuentaBancaria> onlyTarjetas = [];
      for (CuentaBancaria cuenta in cuentaBancaria) {
        if (cuenta.tiposCuentabancaria!.idTipocuentabancaria == 2) {
          onlyTarjetas.add(cuenta);
        }
      }

      setState(() {
        _cuentasBancarias = [];
        _cuentasBancarias.addAll(onlyTarjetas);
      });
    } else {
      // String strC = await FlutterSession().get("cliente").toString();
      // Cliente cliente = Cliente.fromJson(jsonDecode(strC));
      // setState(() {
      //   _beneficiariosDuplicados.clear();
      //   _beneficiariosDuplicados.addAll(cliente.beneficiarios);
      //   _beneficiarios.clear();
      //   _beneficiarios.addAll(_beneficiariosDuplicados);
      // });
    }
  }

  // ignore: non_constant_identifier_names
  void _goto_ConfirmPage(BuildContext context, CuentaBancaria cuentaBancaria) {
    contratacionArguments.cuentaPago = cuentaBancaria;
    if (cuentaBancaria.tiposCuentabancaria!.idTipocuentabancaria == 1) {
      Navigator.of(context).pushNamed('/contratacionCuentaConfirm',
          arguments: contratacionArguments);
    } else {
      Navigator.of(context).pushNamed('/cvv', arguments: {
        "envioRequest": null,
        "contratacionArguments": contratacionArguments
      });
    }
  }

  // ignore: non_constant_identifier_names
  void _goto_addCuentaBancaria(BuildContext context) async {
    await Navigator.of(context).pushNamed("/addCuentaBancaria",
        arguments: RegistrarCuenta.flujoContratarCuenta);
    _getCuentasBancarias();
  }
}
