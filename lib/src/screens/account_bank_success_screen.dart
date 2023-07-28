import 'package:flutter/material.dart';
import 'package:promos/src/constants.dart';
import 'package:promos/src/screens/footer.dart';
import 'package:promos/src/screens/models/appBarModel.dart';

import 'confirmation_screen.dart';

class AccountBankSuccessScreen extends StatelessWidget {
  const AccountBankSuccessScreen({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Container(
          decoration: kColorBodyScreen,
        ),
        Scaffold(
          backgroundColor: kScaffoldBackgroundColor,
          appBar: AppBarModel(
            title: "TARJETAS",
            description: "Administra tus tarjetas",
            iconAppBar: Icons.credit_card,
          ),
          body: Center(
            child: FractionallySizedBox(
              widthFactor: 1.00, // between 0 and 1
              heightFactor: 1.00,
              alignment: Alignment.topCenter,
              child: ConfirmationScreen(
                titleScreen: "Alta de cuenta bancaria",
                bodyTitleInformation:
                    "Cuenta bancaria registrada exitosamente.",
                bodyInformation: "¿Qué desea hacer?",
                onPressedFirstButton: () =>
                    Navigator.of(context).pushNamed('/home'),
                textFirstButton: "IR AL MENÚ PRINCIPAL",
                iconFirstButton: Icons.home,
                onPressedSecondButton: () => Navigator.of(context)
                    .pushNamed('/'), //agregar ruta de la seccion de tarjetas
                textSecondButton: "VOLVER A SECCIÓN DE TARJETAS",
                iconSecondButton: Icons.credit_card,
              ),
            ),
          ),
          // bottomNavigationBar: BottomAppBar(
          //     color: Colors.transparent, elevation: 0, child: Footer()),
          persistentFooterButtons: const [Footer(true)],
        ),
      ],
    );
  }
}
