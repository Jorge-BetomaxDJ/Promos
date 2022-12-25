import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:promos/src/components/services/ticket_service.dart';
import 'package:promos/src/constants.dart';
import 'package:promos/src/screens/models/appBarModel.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';

import '../components/util.dart';
import 'footer.dart';

class NuevoTicket extends StatefulWidget {
  const NuevoTicket({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _NuevoTicket createState() => _NuevoTicket();
}

class _NuevoTicket extends State<NuevoTicket> {
  late TextEditingController searchController;

  @override
  void initState() {
    searchController = TextEditingController();
    super.initState();
  }

  String selectedValue = "2000";

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Container(
          decoration: BoxDecoration(
              image: DecorationImage(
                  image: const AssetImage("assets/images/bitmap.png"),
                  colorFilter: ColorFilter.mode(
                      Colors.white.withOpacity(0.95), BlendMode.dstATop),
                  fit: BoxFit.cover)),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBarModel(
            title: "NUEVO TICKET",
            description: "Crear ticket",
            iconAppBar: Icons.credit_card,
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
            decoration: kColorBodyScreen,
            width: 80.0.w,
            height: 70.h,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text("Monto",
                    style: TextStyle(
                        fontSize: 18.0.sp,
                        color: kColorWhite,
                        fontWeight: FontWeight.bold)),
                DropdownButton(
                  items: dropdownItems,
                  value: selectedValue,
                  onChanged: (String? newValue) {
                    setState(() {
                      selectedValue = newValue!;
                    });
                  },
                ),
                //TextButton(onPressed: onPressed, child: child)
                TextButton(
                    onPressed: () => _crearTicket(),
                    child: Text("Crear ticket",
                        style: TextStyle(fontSize: 12.0.sp)))
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<DropdownMenuItem<String>> get dropdownItems {
    List<DropdownMenuItem<String>> menuItems = [
      DropdownMenuItem(child: Text("2000"), value: "2000"),
      DropdownMenuItem(child: Text("5000"), value: "5000"),
      DropdownMenuItem(child: Text("10000"), value: "10000"),
      DropdownMenuItem(child: Text("20000"), value: "20000"),
      DropdownMenuItem(child: Text("50000"), value: "50000"),
      DropdownMenuItem(child: Text("100000"), value: "100000"),
    ];
    return menuItems;
  }

  Future<void> _crearTicket() async {
    String? sessionn = await Util.storage.read(key: "cliente");
    String? pass = await Util.storage.read(key: "token");
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String telefono = prefs.getString('telefono')!;

    print(sessionn);
    print(pass);
    print(telefono);

    TicketService ticketService = new TicketService();
    Response? response = await ticketService.crearTicket(
        telefono, pass!, sessionn!, selectedValue);
    if (response != null) {
      if (response.statusCode == 200) {
        print(response.body);
      }
    }
  }
}
