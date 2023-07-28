import 'package:flutter/material.dart';

class MiNombrePantalla extends StatefulWidget {
  const MiNombrePantalla({
    Key? key,
  }) : super(key: key);

  @override
  MiNombrePantallaState createState() => MiNombrePantallaState();
}

class MiNombrePantallaState extends State<MiNombrePantalla> {
  //GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Container(
          decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage("assets/images/back.jpg"),
                  fit: BoxFit.cover)),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          // appBar: AppBar(
          //     automaticallyImplyLeading: false,
          //     toolbarHeight: 12.0.h,
          //     backgroundColor: Colors.transparent,
          //     elevation: 0,
          //     flexibleSpace: Header("Plantilla")),
          body: Center(
            child: FractionallySizedBox(
              widthFactor: 0.90, // between 0 and 1
              heightFactor: 1.00,
              alignment: Alignment.topCenter,
              child: _getBody(context),
            ),
          ),
          // bottomNavigationBar: BottomAppBar(
          //     color: Colors.transparent, elevation: 0, child: Footer()),
          // persistentFooterButtons: [FooterButtons()],
        )
      ],
    );
  }

  Widget _getBody(BuildContext context) {
    return const SingleChildScrollView(
      child: Column(
        children: <Widget>[],
      ),
    );
  }
}
