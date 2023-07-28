import 'package:flutter/material.dart';
import 'package:promos/src/constants.dart';
import 'package:promos/src/screens/models/appBarModel.dart';
import 'package:sizer/sizer.dart';

import '../components/responsesSOAP/ticket_result.dart';
import 'footer.dart';

class Reportes extends StatefulWidget {
  const Reportes({
    Key? key,
  }) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api
  _Reportes createState() => _Reportes();
}

class _Reportes extends State<Reportes> {
  late TextEditingController searchController;
  late bool _isError = false;
  late CreateNewTicketResult createNewTicketResult;

  void showToast() {
    setState(() {
      _isError = !_isError;
    });
  }

  @override
  void initState() {
    searchController = TextEditingController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Scaffold(
          backgroundColor: kColorBody,
          appBar: AppBarModel(title: "CREAR REPORTE"),
          body: SingleChildScrollView(
              child: Column(children: [
            Center(
                child: Container(
              width: 80.0.w,
              //height: 80.0.h,
              padding: EdgeInsets.only(top: 1.0.h),
              alignment: Alignment.topCenter,
              child: _getBody(context),
            )),
          ])),
          persistentFooterButtons: const [Footer(true)],
        )
      ],
    );
  }

  Widget _getBody(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(
          "TIPO REPORTE",
          style: TextStyle(
              fontSize: 18.0.sp,
              color: kColorWhite,
              fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        //TextButton(onPressed: onPressed, child: child)
        ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: kColorBTNAzulB,
              foregroundColor: kColorBTNAzulL,
            ),
            onPressed: () =>
                Navigator.of(context).pushNamed('/ultimos10Tickets'),
            child: Text("ULTIMOS 10", style: TextStyle(fontSize: 16.0.sp))),
        ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: kColorBTNAzulB,
              foregroundColor: kColorBTNAzulL,
            ),
            onPressed: () =>
                Navigator.of(context).pushNamed('/reporteProductDetail'),
            child: Text("RESUMEN DE GANANCIA",
                style: TextStyle(fontSize: 16.0.sp))),
        ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: kColorBTNAzulB,
              foregroundColor: kColorBTNAzulL,
            ),
            onPressed: () =>
                Navigator.of(context).pushNamed('/reporteProductDetailTicket'),
            child: Text("LIQUIDACION TENDERO",
                style: TextStyle(fontSize: 16.0.sp))),
        ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: kColorBTNAzulB,
              foregroundColor: kColorBTNAzulL,
            ),
            onPressed: () =>
                Navigator.of(context).pushNamed('/reporteLiquidacionTedero'),
            child: Text("LIQUIDACION DIARIA",
                style: TextStyle(fontSize: 16.0.sp))),
      ],
    );
  }
}
