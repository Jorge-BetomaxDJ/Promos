// ignore_for_file: file_names

// ignore_for_file: prefer_interpolation_to_compose_strings

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart' hide Image;
import 'package:flutter/services.dart';
import 'package:flutter_blue/flutter_blue.dart';
import 'package:flutter_esc_pos_utils/flutter_esc_pos_utils.dart';
// ignore: depend_on_referenced_packages
import 'package:image/image.dart';

import '../components/blue_print.dart';
import '../components/responsesSOAP/GetLastTop10TicketCreatesResult.dart';
import '../components/util.dart';
import '../constants.dart';

FlutterBlue flutterBlue = FlutterBlue.instance;

class ImprimirUltimos10V extends StatefulWidget {
  final GetLastTop10TicketCreatesResult lastTop10TicketResult;
  const ImprimirUltimos10V(
    this.lastTop10TicketResult, {
    Key? key,
  }) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api, no_logic_in_create_state
  _ImprimirUltimos10V createState() =>
      _ImprimirUltimos10V(lastTop10TicketResult);
}

class _ImprimirUltimos10V extends State<ImprimirUltimos10V> {
  GetLastTop10TicketCreatesResult lastTop10TicketResult;
  List<ScanResult>? scanResult;
  String? _nombreImpresora = "";

  _ImprimirUltimos10V(this.lastTop10TicketResult);

  @override
  void initState() {
    super.initState();
    _consultarConfiguracion();

    if (kDebugMode) {
      print(
          "Numero de tikets: ${lastTop10TicketResult.diffgram!.newDataSet!.table!.length}");
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  void findDevices() {
    flutterBlue.startScan(timeout: const Duration(seconds: 4));
    flutterBlue.scanResults.listen((results) {
      if (!mounted) return;
      setState(() {
        scanResult = results;
      });
    });
    flutterBlue.stopScan();
  }

  void printWithDevice(BluetoothDevice device) async {
    const PaperSize paper = PaperSize.mm58;
    final profile = await CapabilityProfile.load();

    final tiket = await ticketEnGrande(
      paper,
      profile,
      lastTop10TicketResult,
    );

    final printer = BluePrint();
    printer.add(tiket);
    if (kDebugMode) {
      print("Printer Creado ........................");
    }
    await device.connect();
    if (kDebugMode) {
      print("Conectado ........................");
    }
    await printer.printData(device);
    if (kDebugMode) {
      print("Imprimiento ........................");
    }
    await device.disconnect();
    if (kDebugMode) {
      print("Desconectado ........................");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kColorBody,
      appBar: AppBar(
        title: const Text('SELECCIONA IMPRESORA'),
        backgroundColor: kColorHead,
      ),
      body: ListView.separated(
        itemBuilder: (context, index) {
          if (kDebugMode) {
            if (_nombreImpresora != null) {
              print("Imresora Config: ${_nombreImpresora!}");
              print("Imresora name: ${scanResult![index].device.name}");
            }
          }
          if (_nombreImpresora != null && _nombreImpresora != "") {
            if (_nombreImpresora == scanResult![index].device.name) {
              return ListTile(
                title: Text(scanResult![index].device.name),
                subtitle: Text(scanResult![index].device.id.id),
                tileColor: Colors.white,
                onTap: () => printWithDevice(scanResult![index].device),
              );
            }
          } else {
            return ListTile(
              title: Text(scanResult![index].device.name),
              subtitle: Text(scanResult![index].device.id.id),
              tileColor: Colors.white,
              onTap: () => printWithDevice(scanResult![index].device),
            );
          }
          return null;
        },
        separatorBuilder: (context, index) => const Divider(),
        itemCount: scanResult?.length ?? 0,
      ),
      floatingActionButton: TextButton(
        onPressed: () {
          findDevices();
        },
        child: const Text('Buscar dispositivos'),
      ),
    );
  }

  Future<List<int>> ticketEnGrande(
    PaperSize paper,
    CapabilityProfile profile,
    GetLastTop10TicketCreatesResult lastTop10TicketResult,
  ) async {
    final Generator ticket = Generator(paper, profile);
    List<int> bytes = [];

    // Print image
    final ByteData data =
        await rootBundle.load('assets/images/enGrandeApuestas.png');
    final Uint8List imageBytes = data.buffer.asUint8List();
    final image = decodeImage(imageBytes);
    bytes += ticket.image(image!, align: PosAlign.right);

    for (var element in lastTop10TicketResult.diffgram!.newDataSet!.table!) {
      bytes += ticket.text("TICKET NUMBER: " + element.ticketNumber,
          //linesAfter: 1,
          styles: const PosStyles(
            align: PosAlign.left,
            width: PosTextSize.size3,
          ));
      bytes += ticket.text("DATE CREATE: ${element.datetimeCreate}",
          //linesAfter: 1,
          styles: const PosStyles(
            align: PosAlign.left,
            width: PosTextSize.size3,
          ));
      bytes += ticket.text("NAME STATUS: ${element.currentStatusName}",
          //linesAfter: 1,
          styles: const PosStyles(
            align: PosAlign.left,
            width: PosTextSize.size3,
          ));
      bytes += ticket.text("AMOUNT: ${element.amount}",
          //linesAfter: 1,
          styles: const PosStyles(
            align: PosAlign.left,
            width: PosTextSize.size3,
          ));
      bytes += ticket.text("AMOUNT CURRENT: ${element.amountCurrentBalance}",
          //linesAfter: 1,
          styles: const PosStyles(
            align: PosAlign.left,
            width: PosTextSize.size3,
          ));
      bytes += ticket.text("AMOUNT CASHIER: ${element.amountCashierPaid}",
          //linesAfter: 1,
          styles: const PosStyles(
            align: PosAlign.left,
            width: PosTextSize.size3,
          ));
      bytes += ticket.text("AREA: ${element.area}",
          //linesAfter: 1,
          styles: const PosStyles(
            align: PosAlign.left,
            width: PosTextSize.size3,
          ));
      bytes += ticket.text(
          "============================================================",
          //linesAfter: 1,
          styles: const PosStyles(
            align: PosAlign.left,
            width: PosTextSize.size3,
          ));
    }

    // Print image
    final ByteData data1 = await rootBundle.load('assets/images/footer.png');
    final Uint8List imageBytes1 = data1.buffer.asUint8List();
    final image1 = decodeImage(imageBytes1);
    bytes += ticket.image(image1!);

    //bytes += ticket.feed(1);
    bytes += ticket.cut();
    return bytes;
  }

  Future<void> _consultarConfiguracion() async {
    _nombreImpresora = await Util.storage.read(key: "nombreImpresora");

    findDevices();
  }
}
