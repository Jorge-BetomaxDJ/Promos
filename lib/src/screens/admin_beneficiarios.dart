import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:promos/src/components/entities/beneficiario.dart';
import 'package:promos/src/components/entities/cliente.dart';
import 'package:promos/src/components/enums.dart';
import 'package:promos/src/components/responses/response_generic.dart';
import 'package:promos/src/components/services/beneficiario_service.dart';
import 'package:promos/src/components/util.dart';
import 'package:promos/src/screens/footer.dart';
import 'package:promos/src/screens/models/button_green_model.dart';
import 'package:http/http.dart';
import 'package:sizer/sizer.dart';
import '../constants.dart';
import 'models/appBarModel.dart';

class AdminBeneficiarios extends StatefulWidget {
  @override
  _AdminBeneficiariosState createState() => _AdminBeneficiariosState();
}

class _AdminBeneficiariosState extends State<AdminBeneficiarios> {
  late TextEditingController searchController;
  late List<Beneficiario>? _beneficiarios;
  late List<Beneficiario>? _beneficiariosDuplicados;

  @override
  void initState() {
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
                      kColorWhite.withOpacity(0.95), BlendMode.dstATop),
                  fit: BoxFit.cover)),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBarModel(
              title: "CONTACTOS",
              description: "Administra tus contactos",
              iconAppBar: Icons.group),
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
            width: 100.0.w,
            height: 8.5.h,
            decoration: kColorBodyScreen,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Contactos disponibles",
                    style: TextStyle(
                        fontSize: 18.0.sp,
                        color: kColorWhite,
                        fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Container(
            height: 56.0.h,
            child: Column(
              children: <Widget>[
                Expanded(child: _getCard(context)),
              ],
            ),
          ),
          ButtonGreenModel(
              textButton: "ALTA DE NUEVO CONTACTO",
              onPressedButton: () => _goto_RegisterBeneficiario(context),
              loading: false)
        ],
      ),
    );
  }

  Widget _getCard(BuildContext context) {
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
          height: 56.0.h,
          width: MediaQuery.of(context).size.width,
          child: Column(
            children: <Widget>[_fillContent(context)],
          ),
        ),
      ],
    );
  }

  Widget _getContact(BuildContext context, int index) {
    return Slidable(
      closeOnScroll: true,
      //actionExtentRatio: 0.23,
      //actionPane: SlidableDrawerActionPane(),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Container(
            width: 15.0.w,
            height: 7.0.h,
            decoration: BoxDecoration(
              image: DecorationImage(
                  image: AssetImage("assets/images/profile_avatar.png"),
                  fit: BoxFit.fitHeight),
            ),
          ),
          Container(
            width: 60.0.w,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  _beneficiarios![index].nombre +
                      " " +
                      _beneficiarios![index].apPaterno +
                      " " +
                      _beneficiarios![index].apMaterno,
                  style: TextStyle(
                      fontSize: 10.0.sp,
                      color: Color(0xff222b45),
                      fontWeight: FontWeight.bold),
                ),
                Row(
                  children: [
                    Text(
                      _beneficiarios![index].telefono.toString(),
                      style: TextStyle(fontSize: 7.0.sp, color: kColorDarkGray),
                    ),
                    _beneficiarios![index].fechaNacimiento != null
                        ? Text(
                            " - " + _beneficiarios![index].fechaNacimiento,
                            style: TextStyle(
                                fontSize: 7.0.sp, color: kColorDarkGray),
                          )
                        : Text("")
                  ],
                ),
                if (_beneficiarios![index].email != null)
                  Text(
                    _beneficiarios![index].email,
                    style: TextStyle(fontSize: 7.0.sp, color: kColorDarkGray),
                  ),
              ],
            ),
          ),
          Container(
            width: 5.0.w,
            child: new _MoreButton(
              key: new Key(""),
            ),
          ),
        ],
      ),
    );
  }

  Widget _fillContent(BuildContext context) {
    if (_beneficiarios != null) {
      if (_beneficiarios!.isNotEmpty) {
        return Expanded(
            child: ListView.separated(
          separatorBuilder: (context, index) => Divider(
            color: kColorWhite,
            thickness: 2,
          ),
          primary: false,
          padding: EdgeInsets.all(5.0.w),
          // crossAxisSpacing: 10,
          itemCount: _beneficiarios!.length,
          itemBuilder: (context, index) => Padding(
              padding: EdgeInsets.all(2.0.w),
              child: _getContact(
                  context, index) // Center(child: Text("Index $index")),
              ),
        ));
      } else {
        return Expanded(
            child: Container(
          margin: EdgeInsets.only(top: 5.0.h, left: 6.0.w, right: 6.0.w),
          child: Text(
            "No hay contactos registrados, por favor agregue uno nuevo para poder continuar.",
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

  void filterSearchResults(String query) {
    List<Beneficiario> dummySearchList = [];
    dummySearchList.addAll(_beneficiariosDuplicados!);
    if (query.isNotEmpty) {
      List<Beneficiario> dummyListData = [];
      dummySearchList.forEach((item) {
        if (item.nombre.toUpperCase().contains(query.toUpperCase()) ||
            item.apPaterno.toUpperCase().contains(query.toUpperCase())) {
          dummyListData.add(item);
        }
      });

      setState(() {
        _beneficiarios!.clear();
        _beneficiarios!.addAll(dummyListData);
      });
      return;
    } else {
      setState(() {
        _beneficiarios!.clear();
        _beneficiarios!.addAll(_beneficiariosDuplicados!);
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
        _beneficiariosDuplicados!.addAll(beneficiarios);
        _beneficiarios!.addAll(_beneficiariosDuplicados!);
      });
    } else {
      // String strC = await FlutterSession().get("cliente").toString();
      String? strC = await Util.storage.read(key: "cliente");
      Cliente? cliente = Cliente.fromJson(jsonDecode(strC!));
      setState(() {
        _beneficiariosDuplicados!.clear();
        _beneficiariosDuplicados!.addAll(cliente!.beneficiarios!);
        _beneficiarios!.clear();
        _beneficiarios!.addAll(_beneficiariosDuplicados!);
      });
    }
  }

  void _deleteBeneficiario(BuildContext context, int index) async {
    //print("eliminando");
    bool? result = await confirmDelete(context, "Eliminar contacto",
        "¿Desea eliminar a: ${_beneficiarios![index].nombre}  ${_beneficiarios![index].apPaterno} ${_beneficiarios![index].apMaterno}?");
    if (result!) {
      String? token = await Util.storage.read(key: "token");
      BeneficiarioService beneficiarioService = new BeneficiarioService();
      ResponseGeneric? response = await beneficiarioService.delete(
          _beneficiarios![index].idBeneficiario, token!);
      if (response != null) {
        if (response.status == "true") {
          await Util.showAlertDialog(
              context, "Eliminación exitosa", "Se ha eliminado el contacto");
          _getBeneficiarios();
        } else {
          //print(response.message);
          Util.showAlertDialog(
              context, "Eliminación fallida", response.message);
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

  _editBeneficiario(BuildContext context, int index) async {
    await Navigator.of(context)
        .pushNamed("/editBeneficiario", arguments: _beneficiarios![index]);
    _getBeneficiarios();
  }

  // ignore: non_constant_identifier_names
  void _goto_RegisterBeneficiario(BuildContext context) async {
    await Navigator.of(context).pushNamed("/registerBeneficiario",
        arguments: RegistrarBeneficiario.flujoContactos);
    _getBeneficiarios();
  }

  _cuentasBeneficiarios(BuildContext context, int index) {
    Navigator.of(context)
        .pushNamed("/cuentasBeneficiario", arguments: _beneficiarios![index]);
  }
}

class _MoreButton extends StatelessWidget {
  const _MoreButton({
    required Key key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return IconButton(
        icon: Icon(
          Icons.double_arrow,
          size: 3.0.h,
        ),
        onPressed: () {});
  }
}
