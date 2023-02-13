import 'package:flutter/material.dart';
import 'package:promos/src/app.dart';
import 'package:promos/src/components/util.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  //print("----------------------------------------------------Iniciando aflutter doctorplicacion master ----------------------------------------------------");
  Util.storage.write(key: "pangeaInitSession", value: "false");
  runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: MyApp()));
  //runApp(MyApp(cameras));
}
