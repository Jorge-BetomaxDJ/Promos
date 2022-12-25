import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:promos/src/components/entities/beneficiario.dart';
import 'package:promos/src/components/entities/cliente.dart';
import 'package:promos/src/components/entities/envio.dart';
import 'package:promos/src/components/enums.dart';
import 'package:promos/src/components/services/beneficiario_service.dart';
import 'package:promos/src/components/util.dart';
import 'package:promos/src/screens/footer.dart';
import 'package:promos/src/screens/models/button_green_model.dart';
import 'package:http/http.dart';
import 'package:sizer/sizer.dart';

import '../constants.dart';
import 'models/appBarModel.dart';
import 'models/container_main_model.dart';

class ContactPage extends StatefulWidget {
  @override
  _ContactPageState createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  late TextEditingController searchController;
  late List<Beneficiario> _beneficiarios;
  late List<Beneficiario> _beneficiariosDuplicados;
  late Envio envio;

  _ContactPageState();

  @override
  void initState() {
    envio = new Envio(null, null, null, null, null, null, null, null, null,
        null, null, null, null, null);
    searchController = new TextEditingController();
    _getBeneficiarios();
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
            title: "ENVÍO ",
            description: "Realiza envíos de factura",
            iconAppBar: Icons.swap_horiz,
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
            titleScreen: "Paso 1/5: Selecciona tu contacto",
            titleBodyScreen: '',
          ),
          Container(
            margin: EdgeInsets.only(top: 2.5.h, bottom: 1.0.h),
            child: Text(
              "¿A quién envías el dinero?",
              style: TextStyle(
                  fontSize: 14.0.sp,
                  color: kColorDarkBlue,
                  fontWeight: FontWeight.bold),
            ),
          ),
          Container(
            height: 44.0.h,
            child: Column(
              children: <Widget>[
                Expanded(child: _getCardContact(context)),
              ],
            ),
          ),
          ButtonGreenModel(
              textButton: "DAR DE ALTA UN NUEVO CONTACTO",
              onPressedButton: () => _goto_RegisterBeneficiario(context),
              loading: false),
        ],
      ),
    );
  }

  Widget _getCardContact(BuildContext context) {
    return Column(
      children: <Widget>[
        // Container(
        //   height: 7.0.h,
        //   padding: EdgeInsets.only(top: 1.5.h, right: 5.0.w),
        //   child: Row(
        //     mainAxisAlignment: MainAxisAlignment.end,
        //     children: <Widget>[
        //       Container(
        //         width: 56.0.w,
        //         child: TextField(
        //           onChanged: (value) {
        //             filterSearchResults(value);
        //           },
        //           controller: searchController,
        //           style: TextStyle(fontSize: 12.0.sp),
        //           decoration: InputDecoration(
        //               prefixIcon: Icon(
        //                 Icons.search,
        //                 size: 3.0.h,
        //                 color: Color.fromRGBO(128, 125, 131, 1),
        //               ),
        //               // contentPadding: EdgeInsets.only(left: 3.5.w),
        //               fillColor: Color.fromRGBO(229, 229, 231, 1),
        //               filled: true,
        //               enabledBorder: OutlineInputBorder(
        //                   borderSide: BorderSide(
        //                       color: Color.fromRGBO(201, 201, 204, 1),
        //                       width: 0),
        //                   borderRadius:
        //                       BorderRadius.all(Radius.circular(12))),
        //               hintText: "Buscar:",
        //               hintStyle: TextStyle(
        //                 fontSize: 12.0.sp,
        //                 color: Color.fromRGBO(128, 125, 131, 1),
        //               )),
        //         ),
        //       )
        //     ],
        //   ),
        // ),
        Container(
          height: 44.0.h,
          padding: EdgeInsets.symmetric(horizontal: 8.0.w),
          width: MediaQuery.of(context).size.width,
          child: Column(
            children: <Widget>[_fillContent(context)],
          ),
        ),
      ],
    );
  }

  Widget _fillContent(BuildContext context) {
    if (_beneficiarios != null) {
      if (_beneficiarios.isNotEmpty) {
        return Expanded(
            child: GridView.count(
                primary: false,
                padding: EdgeInsets.all(3.0.w),
                crossAxisCount: 3,
                children: List.generate(_beneficiarios.length,
                    (index) => _getContact(context, index))));
      } else {
        return Expanded(
            child: Container(
          margin: EdgeInsets.only(top: 5.0.h, left: 6.0.w, right: 6.0.w),
          child: Text(
            "No hay contactos registrados, por favor agregue uno nuevo para poder continuar",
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

  Widget _getContact(BuildContext context, int index) {
    return Container(
      child: ElevatedButton(
        style:
            ElevatedButton.styleFrom(primary: Colors.transparent, elevation: 0),
        child: Column(
          children: <Widget>[
            Container(
              padding: EdgeInsets.all(2.5.w),
              decoration: BoxDecoration(
                  color: kColorGreenButton,
                  borderRadius: BorderRadius.all(Radius.circular(10))),
              child: Icon(Icons.person, size: 5.5.w, color: kColorDarkBlue),
            ),
            Text(
              _beneficiarios[index].nombre,
              style: TextStyle(
                  fontSize: 7.0.sp,
                  color: kColorDarkBlue,
                  fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            Text(
              _beneficiarios[index].apPaterno,
              style: TextStyle(
                  fontSize: 7.0.sp,
                  color: kColorDarkBlue,
                  fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            )
          ],
        ),
        onPressed: () =>
            _goto_selectCuentaBeneficiario(context, _beneficiarios[index]),
      ),
    );
  }

  void filterSearchResults(String query) {
    List<Beneficiario> dummySearchList = [];
    dummySearchList.addAll(_beneficiariosDuplicados);
    if (query.isNotEmpty) {
      List<Beneficiario> dummyListData = [];
      dummySearchList.forEach((item) {
        if (item.nombre.toUpperCase().contains(query.toUpperCase()) ||
            item.apPaterno.toUpperCase().contains(query.toUpperCase())) {
          dummyListData.add(item);
        }
      });

      setState(() {
        _beneficiarios.clear();
        _beneficiarios.addAll(dummyListData);
      });
      return;
    } else {
      setState(() {
        _beneficiarios.clear();
        _beneficiarios.addAll(_beneficiariosDuplicados);
      });
    }
  }

  Future<void> _getBeneficiarios() async {
    BeneficiarioService beneficiarioService = new BeneficiarioService();
    // String token = await FlutterSession().get("token");
    String? token = await Util.storage.read(key: "token");
    Response? response = await beneficiarioService.getList(token!);
    //print(response.body);
    if (response?.statusCode == 200) {
      var beneficiariosObjsJson =
          jsonDecode(Util.utf8convert(response!.body)) as List;
      List<Beneficiario> beneficiarios = beneficiariosObjsJson
          .map((e) => Beneficiario.fromJson(e))
          .cast<Beneficiario>()
          .toList();
      setState(() {
        _beneficiariosDuplicados = [];
        _beneficiarios = [];
        _beneficiariosDuplicados.addAll(beneficiarios);
        _beneficiarios.addAll(_beneficiariosDuplicados);
      });
    } else {
      // String strC = await FlutterSession().get("cliente").toString();
      String? strC = await Util.storage.read(key: "cliente");
      Cliente? cliente = Cliente.fromJson(jsonDecode(strC!));
      setState(() {
        _beneficiariosDuplicados.clear();
        _beneficiariosDuplicados.addAll(cliente!.beneficiarios!);
        _beneficiarios.clear();
        _beneficiarios.addAll(_beneficiariosDuplicados);
      });
    }
  }

  // ignore: non_constant_identifier_names
  void _goto_selectCuentaBeneficiario(
      BuildContext context, Beneficiario beneficiario) {
    //print(beneficiario.nombre);
    envio.beneficiario = beneficiario;
    Navigator.of(context)
        .pushNamed('/selectCuentaBeneficiario', arguments: envio);
  }

  // ignore: non_constant_identifier_names
  void _goto_RegisterBeneficiario(BuildContext context) async {
    await Navigator.of(context).pushNamed("/registerBeneficiario",
        arguments: RegistrarBeneficiario.flujoEnvio);
    _getBeneficiarios();
  }
}
