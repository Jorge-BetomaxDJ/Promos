import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:promos/src/components/entities/beneficiario.dart';
import 'package:promos/src/components/entities/cuenta_bancaria.dart';
import 'package:promos/src/components/enums.dart';
import 'package:promos/src/components/responses/response_generic.dart';
import 'package:promos/src/components/services/cuenta_bancaria_service.dart';
import 'package:promos/src/components/util.dart';
import 'package:promos/src/screens/models/button_green_model.dart';
import 'package:http/http.dart';
import 'package:sizer/sizer.dart';
import '../constants.dart';
import 'footer.dart';
import 'models/appBarModel.dart';

class AdminCuentasBeneficiario extends StatefulWidget {
  final Beneficiario beneficiario;
  AdminCuentasBeneficiario(this.beneficiario);
  @override
  _AdminCuentasBeneficiarioState createState() =>
      _AdminCuentasBeneficiarioState(this.beneficiario);
}

class _AdminCuentasBeneficiarioState extends State<AdminCuentasBeneficiario> {
  late Beneficiario beneficiario;
  late TextEditingController searchController;
  late List<CuentaBancaria> _cuentasBancarias;
  late List<CuentaBancaria> _cuentasBancariasDuplicate;
  late bool hasCuentaInterna;

  @override
  void initState() {
    searchController = new TextEditingController();
    _getCuentasBancarias();

    super.initState();
  }

  _AdminCuentasBeneficiarioState(this.beneficiario);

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
            title: "CONTACTOS ",
            description: "Administra tus contactos",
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
        child: Column(children: <Widget>[
      Container(
          decoration: kColorBodyScreen,
          width: 100.0.w,
          height: 8.5.h,
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text("Tarjetas de ${beneficiario.nombre}",
                style: TextStyle(
                    fontSize: 18.0.sp,
                    color: kColorWhite,
                    fontWeight: FontWeight.bold)),
          ])),
      Container(
          height: 56.0.h,
          // (hasCuentaInterna != null && hasCuentaInterna) ? 56.0.h : 50.0.h,
          child: Column(children: <Widget>[
            Expanded(child: _getCard(context)),
          ])),
      ButtonGreenModel(
          textButton: "ALTA DE NUEVA CUENTA BANCARIA",
          onPressedButton: () =>
              _goto_addCuentaBancariaBeneficiario(context, beneficiario),
          loading: false),
      // if (hasCuentaInterna != null && !hasCuentaInterna)
      //   Container(
      //       margin: EdgeInsets.only(
      //           left: 8.0.w, right: 8.0.w, bottom: 0.3.h, top: 1.0.h),
      //       child: ElevatedButton(
      //           style: ElevatedButton.styleFrom(
      //             padding: EdgeInsets.symmetric(vertical: 1.55.h),
      //             primary: Color(0xff02a7e2),
      //           ),
      //           onPressed: () => _goto_contratarCuentaBancariaBeneficiario(
      //               context, beneficiario),
      //           child: Row(
      //               mainAxisAlignment: MainAxisAlignment.center,
      //               children: <Widget>[
      //                 Text(
      //                   "CONTRATAR NUEVA CUENTA",
      //                   style: TextStyle(
      //                       fontSize: 8.0.sp,
      //                       fontWeight: FontWeight.bold,
      //                       color: kColorWhite),
      //                 )
      //               ])))
    ]));
  }

  Widget _getCard(BuildContext context) {
    return Column(children: <Widget>[
      // Container(
      //   height: 7.0.h,
      //   padding: EdgeInsets.only(top: 1.5.h, right: 5.0.w),
      //   child: Row(
      //     mainAxisAlignment: MainAxisAlignment.end,
      //     children: <Widget>[
      //       Container(
      //         width: 56.0.w,
      //         child: TextField(
      //           onChanged: (value) => filterSearchResults(value),
      //           controller: searchController,
      //           style: TextStyle(fontSize: 12.0.sp),
      //           decoration: InputDecoration(
      //               prefixIcon: Icon(
      //                 Icons.search,
      //                 size: 3.0.h,
      //                 color: Color.fromRGBO(128, 125, 131, 1),
      //               ),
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
          height:
              (hasCuentaInterna != null && hasCuentaInterna) ? 56.0.h : 50.0.h,
          width: MediaQuery.of(context).size.width,
          child: Column(
            children: <Widget>[_fillContent(context)],
          ))
    ]);
  }

  Widget _fillContent(BuildContext context) {
    if (_cuentasBancarias != null) {
      if (_cuentasBancarias.isNotEmpty) {
        return Expanded(
            child: ListView.separated(
          separatorBuilder: (context, index) => Divider(
            color: kColorWhite,
            thickness: 2,
          ),
          primary: false,
          padding: EdgeInsets.all(5.0.w),
          // crossAxisSpacing: 10,
          itemCount: _cuentasBancarias.length,
          itemBuilder: (context, index) => Padding(
              padding: EdgeInsets.all(2.0.w),
              child: _getPaymethods(
                  context, index) // Center(child: Text("Index $index")),
              ),
        ));
      } else {
        return Expanded(
            child: Container(
          margin: EdgeInsets.only(top: 5.0.h, left: 6.0.w, right: 6.0.w),
          child: Text(
            "No hay cuentas registradas para"
            " ${beneficiario.nombre} ${beneficiario.apPaterno} "
            "${beneficiario.apMaterno}, "
            "por favor agregue una nueva.",
            style: TextStyle(fontSize: 15.0.sp),
            textAlign: TextAlign.center,
          ),
        ));
      }
    } else {
      return Container(
        margin: EdgeInsets.only(top: 15.0.h),
        child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(kColorDarkBlue)),
      );
    }
  }

  Widget _getPaymethods(BuildContext context, int index) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Container(
          width: 15.0.w,
          height: 6.0.h,
          decoration: BoxDecoration(
            image: DecorationImage(
                image: AssetImage("assets/images/credit-card.png"),
                fit: BoxFit.fitHeight),
          ),
        ),
        Container(
          width: 55.0.w,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                _cuentasBancarias[index].alias == null
                    ? (_cuentasBancarias[index]
                                .tiposCuentabancaria
                                ?.idTipocuentabancaria ==
                            1
                        ? "CUENTA DE BANCO"
                        : "TARJETA")
                    : _cuentasBancarias[index].alias,
                style: TextStyle(
                    fontSize: 11.0.sp,
                    color: Color(0xff222b45),
                    fontWeight: FontWeight.bold),
              ),
              Row(
                children: [
                  Text(
                    Util.mascaraCuenta(_cuentasBancarias[index].cuenta),
                    style: TextStyle(fontSize: 8.0.sp, color: kColorDarkGray),
                  ),
                ],
              ),
              // Text(
              //   "BANCO ${_cuentasBancarias[index].bancoBean.banco}",
              //   style: TextStyle(fontSize: 8.0.sp, color: kColorDarkGray),
              // ),
            ],
          ),
        ),
        Container(
            width: 10.0.w,
            child: IconButton(
                color: Color(0xff222b45),
                icon: Icon(
                  Icons.delete_outline,
                  size: 3.0.h,
                ),
                onPressed: () => _deleteCuenta(context, index))),
      ],
    );
  }

  Future<void> _getCuentasBancarias() async {
    CuentaBancariaService cuentaBancariaService = new CuentaBancariaService();
    // String token = await FlutterSession().get("token");
    String? token = await Util.storage.read(key: "token");
    Response? response = await cuentaBancariaService.getListFromBeneficiario(
        token!, beneficiario);
    //print(response.body);
    if (response?.statusCode == 200) {
      var cuentasBancariasObjsJson =
          jsonDecode(Util.utf8convert(response!.body)) as List;
      List<CuentaBancaria>? cuentaBancaria;
      cuentaBancaria = cuentasBancariasObjsJson
          .map((e) => CuentaBancaria.fromJson(e))
          .cast<CuentaBancaria>()
          .toList();
      setState(() {
        hasCuentaInterna = Util.hasCuentaInterna(cuentaBancaria!);
        _cuentasBancarias = [];
        _cuentasBancariasDuplicate = [];
        _cuentasBancariasDuplicate.addAll(cuentaBancaria);
        _cuentasBancarias.addAll(_cuentasBancariasDuplicate);
      });
    } else {
      // String strC = await FlutterSession().get("cliente").toString();
      // Cliente cliente = Cliente.fromJson(jsonDecode(strC));
      // setState(() {
      //   _beneficiariosDuplicados.clear();
      //   _beneficiariosDuplicados.addAll(cliente.beneficiarios);
      //   _beneficiarios.clear();
      //   _beneficiarios.addAll(_beneficiariosDuplicados);
      // });
    }
  }

  void filterSearchResults(String query) {
    List<CuentaBancaria> dummySearchList = [];
    dummySearchList.addAll(_cuentasBancariasDuplicate);
    if (query.isNotEmpty) {
      List<CuentaBancaria> dummyListData = [];
      dummySearchList.forEach((item) {
        // if (item.cuenta.toUpperCase().contains(query.toUpperCase()) ||
        //     item.tipo.toUpperCase().contains(query.toUpperCase())) {
        //   dummyListData.add(item);
        // }
        if (item.cuenta.toUpperCase().contains(query.toUpperCase())) {
          dummyListData.add(item);
        }
      });

      setState(() {
        _cuentasBancarias.clear();
        _cuentasBancarias.addAll(dummyListData);
      });
      return;
    } else {
      setState(() {
        _cuentasBancarias.clear();
        _cuentasBancarias.addAll(_cuentasBancariasDuplicate);
      });
    }
  }

  void _deleteCuenta(BuildContext context, int index) async {
    print("eliminando");
    bool? result = await confirmDelete(context, "Eliminar tarjeta",
        "¿Desea eliminar la cuenta con numero: ${Util.mascaraCuenta(_cuentasBancarias[index].cuenta)} ?");
    if (result!) {
      // String token = await FlutterSession().get("token");
      String? token = await Util.storage.read(key: "token");
      CuentaBancariaService cuentaBancariaService = new CuentaBancariaService();
      ResponseGeneric? response =
          await cuentaBancariaService.delete(_cuentasBancarias[index], token!);
      if (response != null) {
        if (response.status == "true") {
          await Util.showAlertDialog(
              context, "Eliminación exitosa", "Se ha eliminado la cuenta");
          _getCuentasBancarias();
        } else {
          //print(response.message);
          Util.showAlertDialog(
              context, "Eliminacion fallida", response.message);
        }
      } else {
        Util.showServiceNotAvailable(context);
      }
    }
  }

  Future<bool?> confirmDelete(
      BuildContext context, String title, String message) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title,
              style: TextStyle(fontSize: 14.0.sp), textAlign: TextAlign.center),
          content: SingleChildScrollView(
              child: Text(message,
                  style: TextStyle(fontSize: 11.0.sp),
                  textAlign: TextAlign.center)),
          actions: <Widget>[
            TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text(
                  "Cancelar",
                  style: TextStyle(fontSize: 12.0.sp),
                )),
            TextButton(
                onPressed: () => Navigator.pop(context, true),
                child: Text("Aceptar", style: TextStyle(fontSize: 12.0.sp)))
          ],
        );
      },
    );
  }

  // ignore: non_constant_identifier_names
  void _goto_addCuentaBancariaBeneficiario(
      BuildContext context, Beneficiario beneficiario) async {
    await Navigator.of(context)
        .pushNamed("/addCuentaBancariaBeneficiario", arguments: {
      "beneficiario": beneficiario,
      "from": RegistrarCuentaBeneficiario.flujoEditarContacto
    });
    _getCuentasBancarias();
  }

  // ignore: non_constant_identifier_names
  // void _goto_contratarCuentaBancariaBeneficiario(
  //     BuildContext context, Beneficiario beneficiario) async {
  //   ContratacionArguments contratacionArguments =
  //       new ContratacionArguments(null, null, beneficiario, null);
  //   await Navigator.of(context).pushNamed('/registerBeneficiarioData',
  //       arguments: contratacionArguments);
  //   _getCuentasBancarias();
  // }
}
