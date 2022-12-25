import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:promos/src/components/entities/factura.dart';
import 'package:promos/src/components/responses/facturas_response.dart';
import 'package:promos/src/components/services/envio_service.dart';
import 'package:promos/src/components/util.dart';
import 'package:promos/src/screens/models/button_green_model.dart';
import 'package:http/http.dart';
import 'package:sizer/sizer.dart';

import '../constants.dart';
import 'footer.dart';
import 'models/appBarModel.dart';

class HistoryPage extends StatefulWidget {
  @override
  _HistoryPageState createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  late List<Factura> _envios;

  @override
  void initState() {
    _getEnvios();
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
            title: "MOVIMIENTOS",
            description: "",
            iconAppBar: Icons.list,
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
          Container(
            width: 100.0.w,
            height: 8.5.h,
            decoration: kColorBodyScreen,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Consulta movimientos",
                    style: TextStyle(
                        fontSize: 18.0.sp,
                        color: kColorWhite,
                        fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Container(
            height: 56.0.h,
            child: Column(
              children: <Widget>[
                _getCardDollar(context),
              ],
            ),
          ),
          ButtonGreenModel(
              textButton: "ENVIAR FACTURA",
              onPressedButton: () => _goto_TransferPage(context),
              loading: false),
        ],
      ),
    );
  }

  Widget _getCardDollar(BuildContext context) {
    if (_envios != null) {
      if (_envios.isNotEmpty) {
        return Expanded(
          child: ListView.separated(
            separatorBuilder: (context, index) => Divider(
              color: kColorDarkBlue,
              thickness: 1,
            ),
            primary: false,
            padding: EdgeInsets.all(5.0.w),
            itemCount: _envios.length,
            shrinkWrap: true,
            itemBuilder: (context, index) {
              return _getRoWListMinus(_envios.length - 1 - index);
            },
          ),
        );
      } else {
        return Expanded(
            child: Container(
          margin: EdgeInsets.only(top: 5.0.h, left: 6.0.w, right: 6.0.w),
          child: Text(
            "No se ha realizado ningun envío.",
            style: TextStyle(fontSize: 15.0.sp),
            textAlign: TextAlign.center,
          ),
        ));
      }
    } else {
      return Container(
        margin: EdgeInsets.only(top: 15.0.h),
        child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(kColorDarkBlue)),
      );
    }
  }

  Widget _getRoWListMinus(int index) {
    return InkWell(
      onTap: () => _goto_TransferDetails(context, _envios[index]),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: <Widget>[
          Container(
            width: 18.0.w,
            height: 5.0.h,
            decoration: BoxDecoration(
              image: DecorationImage(
                  image: AssetImage("assets/images/movimientos_icon.png"),
                  fit: BoxFit.fitHeight),
            ),
          ),
          Expanded(
            child: Container(
              child: Column(
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Text(
                        "Factura ${_envios[index].idFactura}",
                        style: TextStyle(
                            fontSize: 11.0.sp,
                            color: kColorDarkBlue,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  Row(
                    children: <Widget>[
                      Text(
                        //"Fecha factura: ${Util.getFechaFormatted(_envios[index].fechaHoraFact)}",
                        "Fecha factura: ${_envios[index].fechaHoraFact}",
                        style:
                            TextStyle(color: kColorDarkBlue, fontSize: 9.0.sp),
                      ),
                    ],
                  ),
                  Row(
                    children: <Widget>[
                      Text(
                        "Fecha registro: ${_envios[index].fechaRegistro}",
                        style:
                            TextStyle(color: kColorDarkBlue, fontSize: 9.0.sp),
                      ),
                    ],
                  ),
                  Row(
                    children: <Widget>[
                      Text(
                        "Folio: ${_envios[index].folio}",
                        style:
                            TextStyle(color: kColorDarkBlue, fontSize: 9.0.sp),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: <Widget>[
                      Text(
                        "\$ ${Util.numberFormatDoubleToString(_envios[index].total)}",
                        //"\$ ${_envios[index].monto.toStringAsFixed(2)} USD",
                        style: TextStyle(
                            color: kColorDarkBlue,
                            fontSize: 11.0.sp,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Future<void> _getEnvios() async {
    EnvioService envioService = new EnvioService();

    String? token = await Util.storage.read(key: "token");
    Response? response = await envioService.getList(token!);
    print(response?.body);
    if (response?.statusCode == 200) {
      //var enviosObjsJson = jsonDecode(Util.utf8convert(response.body)) as List;
      //List<Envio> envios = enviosObjsJson.map((e) => Envio.fromJson(e)).toList();

      FacturasResponse factResponse = FacturasResponse.fromJson(
          jsonDecode(Util.utf8convert(response!.body)));
      List<Factura> facturas = factResponse.respuesta;

      setState(() {
        _envios = [];
        _envios.addAll(facturas);
      });
    } else {
      // String strC = await Util.storage.read(key: "cliente");
      // Cliente cliente = Cliente.fromJson(jsonDecode(strC));
      setState(() {
        _envios = [];
        // _envios.addAll(cliente.e)
        // _beneficiariosDuplicados.clear();
        // _beneficiariosDuplicados.addAll(cliente.beneficiarios);
        // _beneficiarios.clear();
        // _beneficiarios.addAll(_beneficiariosDuplicados);
      });
    }
  }

  // ignore: non_constant_identifier_names
  void _goto_TransferPage(BuildContext context) {
    Navigator.of(context).pushNamed('/contact');
  }

  // ignore: non_constant_identifier_names
  void _goto_TransferDetails(BuildContext context, Factura factura) {
    Navigator.of(context).pushNamed('/transferDetails', arguments: factura);
  }
}
