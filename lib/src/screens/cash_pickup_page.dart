import 'package:flutter/material.dart';
import 'package:promos/src/components/entities/envio.dart';
import 'package:promos/src/components/services/catalogos_service.dart';
import 'package:sizer/sizer.dart';

import '../constants.dart';
import 'footer.dart';
import 'models/appBarModel.dart';
import 'models/container_main_model.dart';

class CashPickupPage extends StatefulWidget {
  final Envio envio;
  CashPickupPage(this.envio);
  @override
  _CashPickupPageState createState() => _CashPickupPageState(this.envio);
}

class _CashPickupPageState extends State<CashPickupPage> {
  Envio envio;
  late List<Object> _partnerDeliveries;
  late CatalogosService _catalogosService;
  _CashPickupPageState(this.envio);

  @override
  void initState() {
    _catalogosService = new CatalogosService();
    _fetchSocios();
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
              "Seleccione la tienda de conveniencia",
              style: TextStyle(
                  fontSize: 14.0.sp,
                  color: kColorDarkBlue,
                  fontWeight: FontWeight.bold),
            ),
          ),
          Container(
            height: 50.0.h,
            child: Column(
              children: <Widget>[
                Expanded(child: _getCard(context)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _getCard(BuildContext context) {
    return Column(
      children: <Widget>[
        Container(
          height: 50.0.h,
          width: MediaQuery.of(context).size.width,
          child: Column(
            children: <Widget>[_fillContent(context)],
          ),
        ),
      ],
    );
  }

  Widget _fillContent(BuildContext context) {
    if (_partnerDeliveries != null) {
      if (_partnerDeliveries.isNotEmpty) {
        return Expanded(
            child: ListView.separated(
          separatorBuilder: (context, index) => Divider(
            color: kColorWhite,
            thickness: 1,
          ),
          primary: false,
          padding: EdgeInsets.all(5.0.w),
          itemCount: _partnerDeliveries.length,
          itemBuilder: (context, index) => Padding(
              padding: EdgeInsets.all(2.0.w),
              child: _getPartners(
                  context, index) // Center(child: Text("Index $index")),
              ),
        ));
      } else {
        return Expanded(
            child: Container(
          margin: EdgeInsets.only(top: 5.0.h, left: 6.0.w, right: 6.0.w),
          child: Text(
            "Lo sentimos no hay tiendas disponibles para envio.",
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

  Widget _getPartners(BuildContext context, int index) {
    return InkWell(
      onTap: () => _goto_PaymethodsPage(context, _partnerDeliveries[index]),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: <Widget>[
          Container(
            width: 40.0.w,
            height: 6.0.h,
            decoration: BoxDecoration(
              image: DecorationImage(
                  image: AssetImage("assets/images/credit-card.png"),
                  fit: BoxFit.fitHeight),
            ),
          ),
          Container(
            width: 40.0.w,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  "",
                  style: TextStyle(
                      fontSize: 11.0.sp,
                      color: kColorDarkBlue,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _fetchSocios() {
    _catalogosService.getSociosEntrega("MX").then((value) {
      if (value != null) {
        List<Object> onlyCashPickup = [];
        setState(() => _partnerDeliveries = onlyCashPickup);
      }
    });
  }

  // ignore: non_constant_identifier_names
  void _goto_PaymethodsPage(BuildContext context, Object partnerDelivery) {
    print("Envio cashPickUp a : ");
    Navigator.of(context).pushNamed('/paymethods', arguments: envio);
  }
}
