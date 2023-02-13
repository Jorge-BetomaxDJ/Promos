
// ignore_for_file: prefer_interpolation_to_compose_strings

import 'package:esc_pos_utils/esc_pos_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart' hide Image;
import 'package:flutter/services.dart';
import 'package:flutter_blue/flutter_blue.dart';
import 'package:image/image.dart';

import '../components/blue_print.dart';
import '../components/responsesSOAP/GetLastTop10TicketCreatesResult.dart';
import '../constants.dart';

FlutterBlue flutterBlue = FlutterBlue.instance;

class ImprimirUltimos10 extends StatefulWidget {
  final GetLastTop10TicketCreatesResult lastTop10TicketResult;
  const ImprimirUltimos10(this.lastTop10TicketResult, {super.key});

  @override
  // ignore: library_private_types_in_public_api, no_logic_in_create_state
  _ImprimirUltimos10 createState() => _ImprimirUltimos10(lastTop10TicketResult);
}

class _ImprimirUltimos10 extends State<ImprimirUltimos10> {
  GetLastTop10TicketCreatesResult lastTop10TicketResult;
  List<ScanResult>? scanResult;

  _ImprimirUltimos10(this.lastTop10TicketResult);

  @override
  void initState() {
    super.initState();
    findDevices();
  }

  void findDevices() {
    flutterBlue.startScan(timeout: const Duration(seconds: 4));
    flutterBlue.scanResults.listen((results) {
      setState(() {
        scanResult = results;
      });
    });
    flutterBlue.stopScan();
  }

  void printWithDevice(BluetoothDevice device) async {

    await device.connect();
    final printer = BluePrint();

    const PaperSize paper = PaperSize.mm58;
    final profile = await CapabilityProfile.load();

    final tiket = await ticketEnGrande(paper, profile,
      lastTop10TicketResult,
    );

    printer.add(tiket);

    await printer.printData(device);
    device.disconnect();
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
          return ListTile(
            title: Text(scanResult![index].device.name),
            subtitle: Text(scanResult![index].device.id.id),
            tileColor: Colors.white,
            onTap: () => printWithDevice(scanResult![index].device),
          );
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
      PaperSize paper, CapabilityProfile profile,
      GetLastTop10TicketCreatesResult lastTop10TicketResult,
      ) async {
    final Generator ticket = Generator(paper, profile);
    List<int> bytes = [];

    // Print image
    final ByteData data = await rootBundle.load('assets/images/enGrandeApuestas.png');
    final Uint8List imageBytes = data.buffer.asUint8List();
    final image = decodeImage(imageBytes);
    bytes += ticket.image(image!, align: PosAlign.center);

    //Header
    /*
    bytes += ticket.text(titulo,
        styles: PosStyles(
          align: PosAlign.left, bold: true, fontType: PosFontType.fontB
        ));
    bytes += ticket.text(headerText,
        styles: PosStyles(
          align: PosAlign.left,
            bold: true, fontType: PosFontType.fontB
        ));
    bytes += ticket.text(legalText,
        styles: PosStyles(
          align: PosAlign.left,
            bold: true, fontType: PosFontType.fontB
        ));
     */

    //bytes += ticket.hr();

    for (var element in lastTop10TicketResult.diffgram!.newDataSet!.table!) {
          bytes += ticket.text("TICKET NUMBER: " + element.ticketNumber,
              //linesAfter: 1,
              styles: const PosStyles(align: PosAlign.left,width: PosTextSize.size3,)
          );
          bytes += ticket.text("DATE CREATE: ${element.datetimeCreate}",
              //linesAfter: 1,
              styles: const PosStyles(align: PosAlign.left,width: PosTextSize.size3,)
          );
          bytes += ticket.text("NAME STATUS: ${element.currentStatusName}",
              //linesAfter: 1,
              styles: const PosStyles(align: PosAlign.left,width: PosTextSize.size3,)
          );bytes += ticket.text("AMOUNT: ${element.amount}",
              //linesAfter: 1,
              styles: const PosStyles(align: PosAlign.left,width: PosTextSize.size3,)
          );
          bytes += ticket.text("AMOUNT CURRENT: ${element.amountCurrentBalance}",
              //linesAfter: 1,
              styles: const PosStyles(align: PosAlign.left,width: PosTextSize.size3,)
          );
          bytes += ticket.text("AMOUNT CASHIER: ${element.amountCashierPaid}",
              //linesAfter: 1,
              styles: const PosStyles(align: PosAlign.left,width: PosTextSize.size3,)
          );
          bytes += ticket.text("AREA: ${element.area}",
              //linesAfter: 1,
              styles: const PosStyles(align: PosAlign.left,width: PosTextSize.size3,)
          );
          bytes += ticket.text("============================================================",
              //linesAfter: 1,
              styles: const PosStyles(align: PosAlign.left,width: PosTextSize.size3,)
          );

          bytes += ticket.feed(1);
          ///bytes += ticket.hr();

        }



    // Print QR Code using native function
    //bytes += ticket.qrcode(ticketNumber, align: PosAlign.center);

    // Print image
    final ByteData data1 = await rootBundle.load('assets/images/AutorizaColjuegos.png');
    final Uint8List imageBytes1 = data1.buffer.asUint8List();
    final image1 = decodeImage(imageBytes1);
    bytes += ticket.image(image1!, align: PosAlign.left);

    // Print image
    final ByteData data2 = await rootBundle.load('assets/images/Coljuegos.png');
    final Uint8List imageBytes2 = data2.buffer.asUint8List();
    final image2 = decodeImage(imageBytes2);
    bytes += ticket.image(image2!, align: PosAlign.center);

    // Print image
    final ByteData data3 = await rootBundle.load('assets/images/JuegaBien.png');
    final Uint8List imageBytes3 = data3.buffer.asUint8List();
    final image3 = decodeImage(imageBytes3);
    bytes += ticket.image(image3!, align: PosAlign.right);

    bytes += ticket.feed(4);
    ticket.cut();
    return bytes;
  }

}
