import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:promos/src/components/entities/envio.dart';
import 'package:promos/src/components/services/catalogos_service.dart';
import 'package:promos/src/constants.dart';
import 'package:promos/src/screens/footer.dart';
import 'package:promos/src/screens/models/appBarModel.dart';
import 'package:promos/src/screens/models/container_main_model.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sizer/sizer.dart';

class CodigoCobroPage extends StatefulWidget {
  final Envio envio;
  CodigoCobroPage(this.envio, {Key? key}) : super(key: key);
  @override
  _CodigoCobroPageState createState() => _CodigoCobroPageState();
}

class _CodigoCobroPageState extends State<CodigoCobroPage> {
  late Envio envio;
  late CatalogosService _catalogosService;
  late ScreenshotController screenshotController;

  _CodigoCobroPageState();

  @override
  void initState() {
    screenshotController = new ScreenshotController();
    _catalogosService = new CatalogosService();
    _fetchSocios();
    // TODO: implement initState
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
          ContainerMainModel(
            titleScreen: "Envío de dinero",
            titleBodyScreen: '',
          ),
          Container(
            height: 47.0.h,
            child: Column(
              children: <Widget>[
                Expanded(child: getBodyCard(context)),
              ],
            ),
          ),
          Container(
              margin: EdgeInsets.only(left: 8.0.w, right: 8.0.w, top: 1.0.h),
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.only(
                        top: 1.0.h, bottom: 1.0.h, left: 6.6.w, right: 6.6.w),
                    primary: Color(0xff02a7e2),
                  ),
                  onPressed: () => shareCode(),
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Text(
                          "COMPARTIR CÓDIGO",
                          style: TextStyle(
                              fontSize: 10.0.sp,
                              fontWeight: FontWeight.bold,
                              color: kColorWhite),
                        ),
                        Icon(
                          Icons.share,
                          size: 7.0.w,
                        ),
                      ]))),
          Container(
              margin: EdgeInsets.only(left: 8.0.w, right: 8.0.w, top: 1.5.h),
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.only(
                        top: 1.0.h, bottom: 1.0.h, left: 6.6.w, right: 6.6.w),
                    primary: Color(0xff02a7e2),
                  ),
                  onPressed: () => _goto_receipt(context),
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
        ],
      ),
    );
  }

  Widget getBodyCard(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        height: 45.0.h,
        width: MediaQuery.of(context).size.width,
        margin: EdgeInsets.only(left: 8.0.w, right: 8.0.w, top: 2.0.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(5)),
          color: Colors.white,
        ),
        child: Column(children: <Widget>[_fillContent(context)]),
      ),
    );
  }

  Widget _fillContent(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 15.0.h),
      child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(kColorDarkBlue)),
    );
  }

  void _fetchSocios() {
    _catalogosService.getSociosEntrega("MX").then((value) {});
  }

  void shareCode() {
    screenshotController.capture().then((value) => {
          setState(() async {
            if (value != null) {
              final directory = await getApplicationDocumentsDirectory();
              final imagePath =
                  await File("${directory.path}/image.png").create();
              await imagePath.writeAsBytes(value);
              await Share.shareFiles([imagePath.path]);
            }
          })
        });

    /*
    screenshotController.capture().then((Uint8List image) {
      setState(() async {
        if (image != null) {
          final directory = await getApplicationDocumentsDirectory();
          final imagePath = await File("${directory.path}/image.png").create();
          await imagePath.writeAsBytes(image);
          await Share.shareFiles([imagePath.path]);
        }
      });
    }).catchError((onError) {
      print(onError);
    });

    screenshotController.capture().then((Uint8List image) async {
      if (image != null) {
        final directory = await getApplicationDocumentsDirectory();
        final imagePath = await File("${directory.path}/image.png").create();
        await imagePath.writeAsBytes(image);
        await Share.shareFiles([imagePath.path]);
      }
    }).catchError((onError) {
      print(onError);
    });
     */
  }

  // ignore: non_constant_identifier_names
  _goto_receipt(BuildContext context) {
    Navigator.of(context).pushNamed('/receipt', arguments: "");
  }
}
