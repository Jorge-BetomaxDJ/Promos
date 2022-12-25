import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:path_provider/path_provider.dart';
import 'package:promos/src/components/services/envio_service.dart';
import 'package:promos/src/components/util.dart';
import 'package:promos/src/constants.dart';
import 'package:promos/src/screens/footer.dart';
import 'package:promos/src/screens/models/appBarModel.dart';
import 'package:promos/src/screens/models/container_main_model.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sizer/sizer.dart';
import 'dart:developer' as dev;

class ReceiptPage extends StatefulWidget {
  final String idTransferencia;
  ReceiptPage(this.idTransferencia);

  @override
  _ReceiptPageState createState() => _ReceiptPageState(this.idTransferencia);
}

class _ReceiptPageState extends State<ReceiptPage> {
  final String idTransferencia;
  late String html;
  late EnvioService envioService;
  late ScreenshotController screenshotController;

  _ReceiptPageState(this.idTransferencia);
  @override
  void initState() {
    screenshotController = new ScreenshotController();
    envioService = new EnvioService();
    _getReciboPangea();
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
            titleScreen: "Recibo",
            titleBodyScreen: '',
          ),
          Container(
            height: 55.0.h,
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
                  onPressed: html != null ? () => shareCode() : () {},
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Text(
                          "COMPARTIR RECIBO",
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
        ],
      ),
    );
  }

  Widget getBodyCard(BuildContext context) {
    return Container(
      height: 50.0.h,
      width: MediaQuery.of(context).size.width,
      margin: EdgeInsets.only(left: 8.0.w, right: 8.0.w, top: 2.0.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(5)),
        color: Colors.white,
      ),
      child: Column(
        children: [_fillContent(context)],
      ),
    );
  }

  Widget _fillContent(BuildContext context) {
    if (html == null) {
      return Container(
        margin: EdgeInsets.only(top: 15.0.h),
        child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(kColorDarkBlue)),
      );
    } else if (html == "") {
      return Container(
        margin: EdgeInsets.only(top: 15.0.h),
        child: Text(
          "No se pudo obtener el recibo, porfavor intente más tarde.",
          style: TextStyle(fontSize: 15.0.sp),
          textAlign: TextAlign.center,
        ),
      );
    } else {
      return Expanded(
        child: SingleChildScrollView(
          child: Screenshot(
            controller: screenshotController,
            child: Html(
              data: html,
              style: {"html": Style(backgroundColor: Colors.white)},
            ),
          ),
        ),
      );
    }
  }

  void _getReciboPangea() async {
    String? token = await Util.storage.read(key: "token");
    envioService.getReciboPangea(token!, idTransferencia, "es").then((value) {
      if (value != null) {
        dev.log("responseHtml : " + value);
        setState(() => html = value);
      } else {
        setState(() => html = "");
      }
    });
  }

  void shareCode() async {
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
}
