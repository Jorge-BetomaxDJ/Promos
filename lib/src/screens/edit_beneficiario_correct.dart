import 'package:flutter/material.dart';
import 'package:promos/src/screens/footer.dart';
import 'package:promos/src/screens/models/button_green_icon_model.dart';
import 'package:sizer/sizer.dart';

import 'header.dart';

class EditBeneficiarioCorrect extends StatelessWidget {
  const EditBeneficiarioCorrect({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Container(
          decoration: const BoxDecoration(color: Color(0xff2e3a59)),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
              automaticallyImplyLeading: false,
              toolbarHeight: 15.0.h,
              backgroundColor: Colors.transparent,
              elevation: 0,
              flexibleSpace: const Header(
                  "CONTACTOS", "Administra tus contactos", Icons.group)),
          body: Center(
            child: FractionallySizedBox(
              widthFactor: 1.00, // between 0 and 1
              heightFactor: 1.00,
              alignment: Alignment.topCenter,
              child: _getBody(context),
            ),
          ),
          // bottomNavigationBar: BottomAppBar(
          //     color: Colors.transparent, elevation: 0, child: Footer()),
          persistentFooterButtons: const [Footer(true)],
        )
      ],
    );
  }

  Widget _getBody(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: <Widget>[
          Container(
            color: const Color(0xffc5cee0),
            width: 100.0.w,
            height: 8.5.h,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Edición de contacto",
                    style: TextStyle(
                        fontSize: 18.0.sp,
                        color: const Color(0xff222b45),
                        fontWeight: FontWeight.bold)),
                Text("Edita aquí los datos de este contacto",
                    style: TextStyle(
                        fontSize: 9.0.sp,
                        color: const Color(0xff222b45),
                        fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Container(
            width: 100.0.w,
            height: 21.0.h,
            margin: EdgeInsets.only(top: 3.5.h, bottom: 2.0.h),
            decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage("assets/images/pulgar_confirmacion.png"),
                  fit: BoxFit.fitHeight),
            ),
          ),
          Container(
            margin: EdgeInsets.only(bottom: 4.0.h),
            child: Text(
              "Contacto modificado exitosamente.",
              style: TextStyle(
                  fontSize: 14.0.sp,
                  color: Colors.white,
                  fontWeight: FontWeight.bold),
            ),
          ),
          Container(
            margin: EdgeInsets.only(bottom: 4.0.h),
            child: Text(
              "¿Qué desea hacer?",
              style: TextStyle(
                  fontSize: 14.0.sp,
                  color: Colors.white,
                  fontWeight: FontWeight.bold),
            ),
          ),
          ButtonGreenIconModel(
              textButton: "IR AL MENÚ PRINCIPAL",
              iconButton: Icons.home,
              onPressedButton: () => Navigator.of(context).pushNamed('/home')),
          ButtonGreenIconModel(
              textButton: "VOLVER A SECCIÓN DE CONTACTOS",
              iconButton: Icons.group,
              onPressedButton: () =>
                  Navigator.of(context).pushNamed('/adminBeneficiarios'))
        ],
      ),
    );
  }
}
