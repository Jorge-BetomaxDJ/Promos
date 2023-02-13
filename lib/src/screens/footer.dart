// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:promos/src/components/util.dart';
import 'package:sizer/sizer.dart';

import '../constants.dart';

class Footer extends StatefulWidget {
  final bool hasSession;

  const Footer(this.hasSession, {super.key});

  @override
  _FooterState createState() => _FooterState();
}

class _FooterState extends State<Footer> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100.0.h,
      height: 7.0.h,
      padding: EdgeInsets.zero,
      margin: EdgeInsets.zero,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          /*
          if (widget.hasSession)
            InkWell(
              onTap: () => _goHome(context),
              child: Container(
                width: 20.0.w,
                child: Column(
                  children: [
                    SizedBox(
                      child: Icon(
                        Icons.home,
                        size: 4.0.h,
                        color: kColorDarkGray,
                      ),
                      height: 4.5.h,
                    ),
                    Text(
                      "Inicio",
                      style: TextStyle(color: kColorDarkGray, fontSize: 8.0.sp),
                    )
                  ],
                ),
              ),
            ),
          InkWell(
            onTap: () {
              _goAyuda();
            },
            child: Container(
              width: widget.hasSession ? 20.0.w : 30.0.w,
              child: Column(
                children: [
                  SizedBox(
                    child: Icon(
                      Icons.help_sharp,
                      color: kColorDarkGray,
                      size: 4.0.h,
                    ),
                    height: 4.5.h,
                  ),
                  Text(
                    "Ayuda",
                    style: TextStyle(color: kColorDarkGray, fontSize: 8.0.sp),
                  )
                ],
              ),
            ),
          ),
          InkWell(
            onTap: () {
              _goTerminos();
            },
            child: Container(
              width: widget.hasSession ? 20.0.w : 30.0.w,
              margin: EdgeInsets.all(0),
              padding: EdgeInsets.all(0),
              child: Column(
                children: [
                  SizedBox(
                    child: Icon(
                      Icons.article,
                      color: kColorDarkGray,
                      size: 4.0.h,
                    ),
                    height: 4.5.h,
                  ),
                  Text(
                    "Términos",
                    style: TextStyle(color: kColorDarkGray, fontSize: 8.0.sp),
                  )
                ],
              ),
            ),
          ),

           */
          InkWell(
            onTap: () => _showMyDialog(context),
            child: SizedBox(
              width: widget.hasSession ? 20.0.w : 30.0.w,
              child: Column(
                children: [
                  SizedBox(
                    height: 4.5.h,
                    child: Icon(
                      Icons.power_settings_new,
                      size: 4.0.h,
                      color: kColorDarkGray,
                    ),
                  ),
                  Text(
                    "Salir",
                    style: TextStyle(color: kColorDarkGray, fontSize: 8.0.sp),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showMyDialog(BuildContext context) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('¿Realmente desea salir?',
              style: TextStyle(fontSize: 14.0.sp), textAlign: TextAlign.center),
          content: SingleChildScrollView(child: Container()),
          actions: <Widget>[
            TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(
                  "Cancelar",
                  style: TextStyle(fontSize: 12.0.sp),
                )),
            TextButton(
                onPressed: () => _close(context),
                child: Text("Salir", style: TextStyle(fontSize: 12.0.sp)))
          ],
        );
      },
    );
  }

  void _close(BuildContext context) {
    //Navigator.of(context).pushNamedAndRemoveUntil('/', (Route<dynamic> route) => false);
    Util.cerrarSession(context);
  }

  /*
  void _goHome(BuildContext context) {
    Navigator.of(context).pushNamed("/home");
  }

  Future<void> _goAyuda() async {
    print("Ayuda");
    final Uri _url = Uri.parse('https://www.google.com.mx/');
    await canLaunchUrl(_url) ? await launchUrl(_url) : throw 'Could not launch';
  }

  Future<void> _goTerminos() async {
    print("Términos");
    final Uri _url = Uri.parse('https://www.google.com.mx/');
    await canLaunchUrl(_url) ? await launchUrl(_url) : throw 'Could not launch';
  }
   */
}
