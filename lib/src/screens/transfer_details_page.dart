import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:promos/src/components/services/catalogos_service.dart';
import 'package:promos/src/components/services/envio_service.dart';
import 'package:promos/src/components/util.dart';
import 'package:promos/src/constants.dart';
import 'package:promos/src/screens/footer.dart';
import 'package:promos/src/screens/models/appBarModel.dart';
import 'package:promos/src/screens/models/button_green_model.dart';
import 'package:sizer/sizer.dart';

import '../components/entities/factura.dart';

class TransferDetailsPage extends StatefulWidget {
  final Factura factura;
  TransferDetailsPage(this.factura);

  @override
  _TransferDetailsPageState createState() =>
      _TransferDetailsPageState(this.factura);
}

class _TransferDetailsPageState extends State<TransferDetailsPage> {
  Factura factura;

  _TransferDetailsPageState(this.factura);

  @override
  void initState() {
    //getTransferencia();
    //setState(() => this.factura = factura);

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
                Text("Detalle de la factura",
                    style: TextStyle(
                        fontSize: 18.0.sp,
                        color: kColorWhite,
                        fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Container(
            height: 56.0.h,
            margin: EdgeInsets.only(left: 8.0.w, right: 8.0.w, top: 1.0.h),
            child: Column(
              children: <Widget>[
                /*
                transfer == null || _partnerDelivery == null
                    ? Container(
                  margin: EdgeInsets.only(top: 15.0.h),
                  child: CircularProgressIndicator(
                      valueColor:
                      AlwaysStoppedAnimation<Color>(kColorDarkBlue)),
                )
                    : fillContent(),
                 */
                fillContent()
                // _getCardDollar(context),
              ],
            ),
          ),
          ButtonGreenModel(
              textButton: "VER XML",
              onPressedButton: () => _goto_ReceiptPage(context),
              loading: false),
        ],
      ),
    );
  }

  Widget fillContent() {
    return Column(children: <Widget>[
      encabezado(),
      Container(
          child: Divider(
        color: kColorDarkBlue,
        thickness: 1,
        height: 3.0.h,
      )),
      //historial()
    ]);
  }

  Widget encabezado() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: <Widget>[
        Expanded(
          child: Container(
            child: Column(
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Text(
                      "Factura ${factura.idFactura}",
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
                      "Fecha factura: ${factura.fechaHoraFact}",
                      style: TextStyle(color: kColorDarkBlue, fontSize: 9.0.sp),
                    ),
                  ],
                ),
                Row(
                  children: <Widget>[
                    Text(
                      "Fecha registro: ${factura.fechaRegistro}",
                      style: TextStyle(color: kColorDarkBlue, fontSize: 9.0.sp),
                    ),
                  ],
                ),
                Row(
                  children: <Widget>[
                    Text(
                      "Folio: ${factura.folio}",
                      style: TextStyle(color: kColorDarkBlue, fontSize: 9.0.sp),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    Text(
                      "\$ ${factura.total} ",
                      style: TextStyle(
                          color: kColorDarkBlue,
                          fontSize: 11.0.sp,
                          fontWeight: FontWeight.bold),
                    ),
                    Icon(
                      Icons.arrow_forward_outlined,
                      size: 3.5.h,
                      color: kColorDarkBlue,
                    ),
                  ],
                ),
              ],
            ),
          ),
        )
      ],
    );
  }

  Widget historial() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              "Historial",
              style: TextStyle(
                  fontSize: 11.0.sp,
                  color: kColorDarkBlue,
                  fontWeight: FontWeight.bold),
            ),
          ],
        ),
        Container(
          height: 25.0.h,
          width: MediaQuery.of(context).size.width,
          margin: EdgeInsets.only(top: 1.0.h),
          child: Column(
            children: [
              Expanded(
                  child: ListView.separated(
                separatorBuilder: (context, index) => Divider(
                  color: kColorWhite,
                  thickness: 1,
                ),
                primary: false,
                //itemCount: transfer.callbackHistory.length,
                itemCount: 1,
                itemBuilder: (context, index) => Padding(
                    padding: EdgeInsets.all(2.0.w),
                    child: _getHistorial(
                        context, index) // Center(child: Text("Index $index")),
                    ),
              )),
            ],
          ),
        )
      ],
    );
  }

  Widget _getHistorial(BuildContext context, int index) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Text(
          "",
          style: TextStyle(
              fontSize: 9.0.sp,
              color: kColorDarkBlue,
              fontWeight: FontWeight.bold),
        ),
        Text(
          "",
          style: TextStyle(
              fontSize: 9.0.sp,
              color: kColorDarkBlue,
              fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  void _fetchSocios() {}

  Future<void> getTransferencia() async {
    /*
    String token = await Util.storage.read(key: "token");
    EnvioService envioService = new EnvioService();
    Response response =
    await envioService.getTransferenciaPangea(token, envio.folio);
    if (response != null) {
      //print(response.body);
      Transfer transfer = Transfer.fromJson(jsonDecode(Util.utf8convert(response.body)));
      setState(() => this.transfer = transfer);
      _fetchSocios();
    } else {
      Navigator.of(context).pop();
      Util.showServiceNotAvailable(context);
    }
    */
  }

  // ignore: non_constant_identifier_names
  _goto_ReceiptPage(BuildContext context) {
    //Navigator.of(context).pushNamed('/receipt', arguments: envio.folio);
  }
}
