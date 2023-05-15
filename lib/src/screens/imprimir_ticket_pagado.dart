// ignore_for_file: no_logic_in_create_state, duplicate_ignore

import 'package:esc_pos_utils/esc_pos_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart' hide Image;
import 'package:flutter/services.dart';
import 'package:flutter_blue/flutter_blue.dart';
import 'package:image/image.dart';

import '../components/blue_print.dart';
import '../components/responsesSOAP/ticket_result.dart';
import '../components/util.dart';
import '../constants.dart';

FlutterBlue flutterBlue = FlutterBlue.instance;

class ImprimirTicketPagado extends StatefulWidget {
  final CreateNewTicketResult createNewTicketResult;
  const ImprimirTicketPagado(this.createNewTicketResult, {super.key});

  @override
  // ignore: library_private_types_in_public_api, no_logic_in_create_state
  _ImprimirTicketPagado createState() =>
      _ImprimirTicketPagado(createNewTicketResult);
}

class _ImprimirTicketPagado extends State<ImprimirTicketPagado> {
  CreateNewTicketResult createNewTicketResult;
  List<ScanResult>? scanResult;
  String? _nombreImpresora = "";

  _ImprimirTicketPagado(this.createNewTicketResult);

  @override
  void initState() {
    super.initState();
    _consultarConfiguracion();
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

    // TODO Don't forget to choose printer's paper
    const PaperSize paper = PaperSize.mm58;
    final profile = await CapabilityProfile.load();

    final tiket = await ticketEnGrande(
      paper,
      profile,
      createNewTicketResult.dateTimeCreate!,
      createNewTicketResult.amountPaid!,
      createNewTicketResult.ticketId!,
      createNewTicketResult.ticketNumber!,
      createNewTicketResult.folioNumber!,
      createNewTicketResult.dateTimeCashierPaid!,
      createNewTicketResult.folioSerie!,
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
          if (_nombreImpresora != null &&
              _nombreImpresora == scanResult![index].device.name) {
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
    String dateTimeCreate,
    int ticketAmount,
    String ticketID,
    String ticketNumber,
    String folioumber,
    String dateTimeCaiserPaid,
    String folioSerie,
  ) async {
    final Generator ticket = Generator(paper, profile);
    List<int> bytes = [];

    /*
    bytes += ticket.text(folioumber,
        styles: const PosStyles(
          align: PosAlign.left,
          bold: true,
        ));

     */

    // Print image
    final ByteData data =
        await rootBundle.load('assets/images/enGrandeApuestas.png');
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

    bytes += ticket.hr();
    bytes += ticket.row([
      PosColumn(text: 'FECHA', width: 3),
      PosColumn(
          text: dateTimeCreate,
          width: 3,
          styles: const PosStyles(align: PosAlign.left)),
      PosColumn(text: 'CREDITOS', width: 3),
      PosColumn(
          text: ticketAmount.toString(),
          width: 3,
          styles: const PosStyles(align: PosAlign.left)),
    ]);

    bytes += ticket.row([
      PosColumn(text: 'NUM TIQUETE', width: 3),
      PosColumn(
          text: ticketNumber,
          width: 3,
          styles: const PosStyles(align: PosAlign.left)),
      PosColumn(text: 'SERIE', width: 3),
      PosColumn(
          text: folioSerie,
          width: 3,
          styles: const PosStyles(align: PosAlign.left)),
    ]);

    bytes += ticket.hr();

    bytes += ticket.text("CODIGO",
        styles: const PosStyles(
          align: PosAlign.center,
          width: PosTextSize.size3,
        ));
    bytes += ticket.text(ticketID,
        styles: const PosStyles(
            align: PosAlign.center,
            height: PosTextSize.size5,
            bold: true,
            fontType: PosFontType.fontB));

    bytes += ticket.text("VALOR PAGADO",
        styles: const PosStyles(
          align: PosAlign.left,
          width: PosTextSize.size3,
        ));
    bytes += ticket.text(ticketAmount.toString(),
        styles: const PosStyles(
            align: PosAlign.left,
            height: PosTextSize.size5,
            bold: true,
            fontType: PosFontType.fontB));

    // Print QR Code using native function
    //bytes += ticket.qrcode(ticketNumber, align: PosAlign.center);

    bytes += ticket.text("FECHA PAGO: $dateTimeCaiserPaid",
        linesAfter: 1,
        styles: const PosStyles(
          align: PosAlign.left,
          width: PosTextSize.size3,
        ));

    bytes += ticket.text(
        "* El mal funcionamiento de las maquinas anula las jugadas y pagos.",
        containsChinese: true,
        styles: const PosStyles(fontType: PosFontType.fontB));
    bytes += ticket.text(
        "* Este tiquete es un medio de almacenamiento de la informacion ",
        containsChinese: true);
    bytes += ticket.text(
        "  transaccional y sirve para registrar depositos y retiros, ",
        containsChinese: true);
    bytes += ticket.text("  equivalente en pesos a los creditos de juego.",
        containsChinese: true);
    bytes += ticket.text(
        "* El derecho a cobrar el valor de los créditos relacionados en ",
        containsChinese: true);
    bytes += ticket.text("  este tiquete estaran habilitados hasta",
        containsChinese: true);
    bytes += ticket.text("  la fecha indicada de vencimiento.",
        containsChinese: true);
    bytes += ticket.text(
        "* El pago del tiquete solo se efectuara en el establecimiento ",
        containsChinese: true);
    bytes += ticket.text(
        "  donde se emitio. El pago de premios promocionales/acumulados",
        containsChinese: true);
    bytes += ticket.text("  se realizara directamente por la empresa ",
        containsChinese: true);
    bytes += ticket.text(
        "  abstengase de cobrar su premio en el establecimiento.",
        containsChinese: true);

    bytes += ticket.text(
        "* Este tiquete debera tener la informacion legible, y al momento ",
        containsChinese: true);
    bytes += ticket.text(
        "  de presentarse debe estar en las mejores condiciones.",
        containsChinese: true);

    bytes += ticket.text("* Para mas informacion visite www.engrande.com",
        containsChinese: true);
    bytes += ticket.text('* "Juega bien. Ser responsable es parte del juego"',
        containsChinese: true);
    bytes += ticket.text(
        '* "Jugar sin control causa adiccion. El juego es entretenimiento,',
        containsChinese: true);
    bytes += ticket.text('  juega con moderacion".', containsChinese: true);
    bytes += ticket.text("* Prohibida la venta a menores de edad.",
        containsChinese: false);

    /*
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

     */

    bytes += ticket.feed(4);
    ticket.cut();
    return bytes;
  }

  Future<void> _consultarConfiguracion() async {
    _nombreImpresora = await Util.storage.read(key: "nombreImpresora");
  }
}
