import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:promos/src/components/entities/beneficiario.dart';
import 'package:promos/src/components/entities/cuenta_bancaria.dart';
import 'package:promos/src/components/entities/envio.dart';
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

class SelectCuentaBeneficiario extends StatefulWidget {
  final Envio envio;
  SelectCuentaBeneficiario(this.envio);
  @override
  _SelectCuentaBeneficiarioState createState() =>
      _SelectCuentaBeneficiarioState(this.envio);
}

class _SelectCuentaBeneficiarioState extends State<SelectCuentaBeneficiario> {
  late Envio envio;
  late List<CuentaBancaria> _cuentasBancarias;
  late List<CuentaBancaria> _cuentasBancariasDuplicate;
  _SelectCuentaBeneficiarioState(this.envio);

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
            title: "ENVÍO",
            // description: "Realiza envíos a tus contactos",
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
          ContainerMainModel(
            titleScreen: "Paso 2/5: Cuenta de destino",
            titleBodyScreen: '',
          ),
          Container(
            margin: EdgeInsets.only(top: 2.5.h, bottom: 1.0.h),
            child: Text(
              "¿A qué cuenta del contacto envía?",
              style: TextStyle(
                  fontSize: 14.0.sp,
                  color: kColorDarkBlue,
                  fontWeight: FontWeight.bold),
            ),
          ),
          Container(
            height: 43.0.h,
            child: Column(
              children: <Widget>[
                Expanded(child: _getCard(context)),
              ],
            ),
          ),
          ButtonGreenModel(
              textButton: "DAR DE ALTA NUEVA CUENTA",
              onPressedButton: () => _goto_addCuentaBancariaBeneficiario(
                  context, envio.beneficiario),
              loading: false),
          Container(
              margin: EdgeInsets.only(
                  left: 8.0.w, right: 8.0.w, bottom: 0.3.h, top: 1.0.h),
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 1.55.h),
                    primary: Color(0xff02a7e2),
                  ),
                  onPressed: () => _goto_cashPickup(context),
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: <Widget>[
                        Text(
                          "ENVIAR A TIENDA DE CONVENENCIA",
                          style: TextStyle(
                              fontSize: 8.0.sp,
                              fontWeight: FontWeight.bold,
                              color: kColorWhite),
                        ),
                        Icon(
                          FontAwesomeIcons.store,
                          size: 5.0.w,
                        ),
                      ])))
        ],
      ),
    );
  }

  Widget _getCard(BuildContext context) {
    return Column(
      children: <Widget>[
        // Container(
        //   height: 7.0.h,
        //   padding: EdgeInsets.only(top: 1.5.h, right: 5.0.w),
        //   child: Row(
        //     mainAxisAlignment: MainAxisAlignment.end,
        //     children: <Widget>[
        //       Container(
        //         width: 56.0.w,
        //         child: TextField(
        //           onChanged: (value) => filterSearchResults(value),
        //           controller: searchController,
        //           style: TextStyle(fontSize: 12.0.sp),
        //           decoration: InputDecoration(
        //               prefixIcon: Icon(
        //                 Icons.search,
        //                 size: 3.0.h,
        //                 color: Color.fromRGBO(128, 125, 131, 1),
        //               ),
        //               fillColor: Color.fromRGBO(229, 229, 231, 1),
        //               filled: true,
        //               enabledBorder: OutlineInputBorder(
        //                   borderSide: BorderSide(
        //                       color: Color.fromRGBO(201, 201, 204, 1),
        //                       width: 0),
        //                   borderRadius:
        //                       BorderRadius.all(Radius.circular(12))),
        //               hintText: "Buscar:",
        //               hintStyle: TextStyle(
        //                 fontSize: 12.0.sp,
        //                 color: Color.fromRGBO(128, 125, 131, 1),
        //               )),
        //         ),
        //       )
        //     ],
        //   ),
        // ),
        Container(
          height: 43.0.h,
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
      onTap: () => _goto_PaymethodsPage(context, _cuentasBancarias[index]),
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
                // Text(
                //   "BANCO ${_cuentasBancarias[index].bancoBean.banco}",
                //   style: TextStyle(fontSize: 8.0.sp, color: kColorDarkGray),
                // ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _getCuentasBancarias() async {
    CuentaBancariaService cuentaBancariaService = new CuentaBancariaService();
    // String token = await FlutterSession().get("token");
    String? token = await Util.storage.read(key: "token");
    Response? response = await cuentaBancariaService.getListFromBeneficiario(
        token!, envio.beneficiario);
    //print(response.body);
    if (response?.statusCode == 200) {
      var cuentasBancariasObjsJson =
          jsonDecode(Util.utf8convert(response!.body)) as List;
      List<CuentaBancaria>? cuentaBancaria = cuentasBancariasObjsJson
          .map((e) => CuentaBancaria.fromJson(e))
          .cast<CuentaBancaria>()
          .toList();
      setState(() {
        _cuentasBancarias = [];
        _cuentasBancariasDuplicate = [];
        _cuentasBancariasDuplicate.addAll(cuentaBancaria);
        _cuentasBancarias.addAll(_cuentasBancariasDuplicate);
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
  void _goto_addCuentaBancariaBeneficiario(
      BuildContext context, Beneficiario? beneficiario) async {
    await Navigator.of(context).pushNamed("/addCuentaBancariaBeneficiario",
        arguments: {
          "beneficiario": beneficiario,
          "from": RegistrarCuentaBeneficiario.flujoEnvio
        });
    _getCuentasBancarias();
  }

  // ignore: non_constant_identifier_names
  void _goto_PaymethodsPage(
      BuildContext context, CuentaBancaria cuentaBancariaDestino) {
    envio.cuentaReceptor = cuentaBancariaDestino;
    Navigator.of(context).pushNamed('/paymethods', arguments: envio);
  }

  // ignore: non_constant_identifier_names
  void _goto_cashPickup(BuildContext context) {
    envio.cuentaReceptor = null;
    Navigator.of(context).pushNamed("/cashPickup", arguments: envio);
  }
}
