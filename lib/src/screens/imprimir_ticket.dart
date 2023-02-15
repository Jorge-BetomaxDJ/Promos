
// ignore_for_file: library_private_types_in_public_api

import 'package:esc_pos_utils/esc_pos_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart' hide Image;
import 'package:flutter/services.dart';
import 'package:flutter_blue/flutter_blue.dart';
import 'package:image/image.dart';
import 'package:intl/intl.dart';

import '../components/blue_print.dart';
import '../components/responsesSOAP/ticket_result.dart';
import '../constants.dart';

FlutterBlue flutterBlue = FlutterBlue.instance;

class ImprimirTicket extends StatefulWidget {
  final CreateNewTicketResult createNewTicketResult;
  const ImprimirTicket(this.createNewTicketResult, {super.key});

  @override
  // ignore: no_logic_in_create_state
  _ImprimirTicket createState() => _ImprimirTicket(createNewTicketResult);
}

class _ImprimirTicket extends State<ImprimirTicket> {
  CreateNewTicketResult createNewTicketResult;
  List<ScanResult>? scanResult;

  _ImprimirTicket(this.createNewTicketResult);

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
    /*
    String ticketID = "10085797795151751";
    String ticketNumber = "238DBC30";
    String dateTimeCreate = "2022-12-28T03:32:31";
    String ticketAmount = "2000";
    String dateTimeExpiration = "2023-12-27T04:00:00";
    String titulo = "EDS INVERSIONES S.A.S";
    String local = "BAR_21";
    String headerText = "NIT 900.624.957-6";
    String footerText = "EL DERECHO A COBRAR EL PREMIO PRESCRIBE EN EL TERMINO DE 1 AÑO, CONTADOS A PARTIR DE LA FECHA DEL  DEPOSITO .";
    String legalText = "CONTRATO DE CONCESION - C1862";
    String nUC = "NxxxxxUxxxxxC";
    String folioNumber = "447";
     */

    await device.connect();
    final printer = BluePrint();

    /*
    final gen = Generator(PaperSize.mm58, await CapabilityProfile.load());
    printer.add(gen.qrcode('https://altospos.com'));
    printer.add(gen.text('Hello'));
    printer.add(gen.text('World', styles: const PosStyles(bold: true)));
    printer.add(gen.feed(1));
     */

    // TODO Don't forget to choose printer's paper
    const PaperSize paper = PaperSize.mm58;
    final profile = await CapabilityProfile.load();

    // TEST PRINT
    //final tiket = await testTicket(paper, profile);

    // DEMO RECEIPT
    //final tiket = await demoReceipt(paper, profile);

    final tiket = await ticketEnGrande(paper, profile,
        createNewTicketResult.titulo!,
        createNewTicketResult.headerText!,
        createNewTicketResult.legalText!,
        createNewTicketResult.dateTimeCreate!,
        createNewTicketResult.ticketAmount!,
        createNewTicketResult.local!,
        createNewTicketResult.footerText!,
        createNewTicketResult.ticketId!,
        createNewTicketResult.ticketNumber!,
        createNewTicketResult.folioNumber!,
        createNewTicketResult.dateTimeExpiration!);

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

  Future<List<int>> testTicket1() async {
    //final List<int> bytes = [];
    // Using default profile
    final profile = await CapabilityProfile.load();
    final generator = Generator(PaperSize.mm58, profile);
    List<int> bytes = [];

    bytes += generator.text(
        'Regular: aA bB cC dD eE fF gG hH iI jJ kK lL mM nN oO pP qQ rR sS tT uU vV wW xX yY zZ');
    //bytes += generator.text('Special 1: àÀ èÈ éÉ ûÛ üÜ çÇ ôÔ', styles: PosStyles(codeTable: PosCodeTable.westEur));
    //bytes += generator.text('Special 2: blåbærgrød', styles: PosStyles(codeTable: PosCodeTable.westEur));

    bytes += generator.text('Bold text', styles: const PosStyles(bold: true));
    bytes += generator.text('Reverse text', styles: const PosStyles(reverse: true));
    bytes += generator.text('Underlined text',
        styles: const PosStyles(underline: true), linesAfter: 1);
    bytes +=
        generator.text('Align left', styles: const PosStyles(align: PosAlign.left));
    bytes += generator.text('Align center',
        styles: const PosStyles(align: PosAlign.center));
    bytes += generator.text('Align right',
        styles: const PosStyles(align: PosAlign.right), linesAfter: 1);

    bytes += generator.text('Text size 200%',
        styles: const PosStyles(
          height: PosTextSize.size2,
          width: PosTextSize.size2,
        ));

    bytes += generator.feed(2);
    bytes += generator.cut();
    return bytes;
  }

  Future<List<int>> demoReceipt(
      PaperSize paper, CapabilityProfile profile) async {
    final Generator ticket = Generator(paper, profile);
    List<int> bytes = [];

    // Print image
    final ByteData data = await rootBundle.load('assets/logo_en_grande.png');
    final Uint8List imageBytes = data.buffer.asUint8List();
    final image = decodeImage(imageBytes);
    bytes += ticket.image(image!);

    bytes += ticket.text('EN GRANDE',
        styles: const PosStyles(
          align: PosAlign.center,
          height: PosTextSize.size2,
          width: PosTextSize.size2,
        ),
        linesAfter: 1);

    bytes += ticket.text('889  Watson Lane',
        styles: const PosStyles(align: PosAlign.center));
    bytes += ticket.text('New Braunfels, TX',
        styles: const PosStyles(align: PosAlign.center));
    bytes += ticket.text('Tel: 830-221-1234',
        styles: const PosStyles(align: PosAlign.center));
    bytes += ticket.text('Web: www.example.com',
        styles: const PosStyles(align: PosAlign.center), linesAfter: 1);

    bytes += ticket.hr();
    bytes += ticket.row([
      PosColumn(text: 'Qty', width: 1),
      PosColumn(text: 'Item', width: 7),
      PosColumn(
          text: 'Price', width: 2, styles: const PosStyles(align: PosAlign.right)),
      PosColumn(
          text: 'Total', width: 2, styles: const PosStyles(align: PosAlign.right)),
    ]);

    bytes += ticket.row([
      PosColumn(text: '2', width: 1),
      PosColumn(text: 'ONION RINGS', width: 7),
      PosColumn(
          text: '0.99', width: 2, styles: const PosStyles(align: PosAlign.right)),
      PosColumn(
          text: '1.98', width: 2, styles: const PosStyles(align: PosAlign.right)),
    ]);
    bytes += ticket.row([
      PosColumn(text: '1', width: 1),
      PosColumn(text: 'PIZZA', width: 7),
      PosColumn(
          text: '3.45', width: 2, styles: const PosStyles(align: PosAlign.right)),
      PosColumn(
          text: '3.45', width: 2, styles: const PosStyles(align: PosAlign.right)),
    ]);
    bytes += ticket.row([
      PosColumn(text: '1', width: 1),
      PosColumn(text: 'SPRING ROLLS', width: 7),
      PosColumn(
          text: '2.99', width: 2, styles: const PosStyles(align: PosAlign.right)),
      PosColumn(
          text: '2.99', width: 2, styles: const PosStyles(align: PosAlign.right)),
    ]);
    bytes += ticket.row([
      PosColumn(text: '3', width: 1),
      PosColumn(text: 'CRUNCHY STICKS', width: 7),
      PosColumn(
          text: '0.85', width: 2, styles: const PosStyles(align: PosAlign.right)),
      PosColumn(
          text: '2.55', width: 2, styles: const PosStyles(align: PosAlign.right)),
    ]);
    bytes += ticket.hr();

    bytes += ticket.row([
      PosColumn(
          text: 'TOTAL',
          width: 6,
          styles: const PosStyles(
            height: PosTextSize.size2,
            width: PosTextSize.size2,
          )),
      PosColumn(
          text: '\$10.97',
          width: 6,
          styles: const PosStyles(
            align: PosAlign.right,
            height: PosTextSize.size2,
            width: PosTextSize.size2,
          )),
    ]);

    bytes += ticket.hr(ch: '=', linesAfter: 1);

    bytes += ticket.row([
      PosColumn(
          text: 'Cash',
          width: 7,
          styles: const PosStyles(align: PosAlign.right, width: PosTextSize.size2)),
      PosColumn(
          text: '\$15.00',
          width: 5,
          styles: const PosStyles(align: PosAlign.right, width: PosTextSize.size2)),
    ]);
    bytes += ticket.row([
      PosColumn(
          text: 'Change',
          width: 7,
          styles: const PosStyles(align: PosAlign.right, width: PosTextSize.size2)),
      PosColumn(
          text: '\$4.03',
          width: 5,
          styles: const PosStyles(align: PosAlign.right, width: PosTextSize.size2)),
    ]);

    // Print QR Code from image
    // try {
    //   const String qrData = 'example.com';
    //   const double qrSize = 200;
    //   final uiImg = await QrPainter(
    //     data: qrData,
    //     version: QrVersions.auto,
    //     gapless: false,
    //   ).toImageData(qrSize);
    //   final dir = await getTemporaryDirectory();
    //   final pathName = '${dir.path}/qr_tmp.png';
    //   final qrFile = File(pathName);
    //   final imgFile = await qrFile.writeAsBytes(uiImg.buffer.asUint8List());
    //   final img = decodeImage(imgFile.readAsBytesSync());

    //   bytes += ticket.image(img);
    // } catch (e) {
    //   print(e);
    // }

    // Print QR Code using native function
    bytes += ticket.qrcode('https://www.google.com.mx');

    bytes += ticket.feed(2);
    bytes += ticket.text('Thank you!',
        styles: const PosStyles(align: PosAlign.center, bold: true));

    final now = DateTime.now();
    final formatter = DateFormat('MM/dd/yyyy H:m');
    final String timestamp = formatter.format(now);
    bytes += ticket.text(timestamp,
        styles: const PosStyles(align: PosAlign.center), linesAfter: 2);

    ticket.feed(6);
    ticket.cut();
    return bytes;
  }

  Future<List<int>> ticketEnGrande(
      PaperSize paper, CapabilityProfile profile,
      String titulo,
      String headerText,
      String legalText,
      String dateTimeCreate,
      int ticketAmount,
      String local,
      String footerText,
      String ticketID,
      String ticketNumber,
      String folioumber,
      String dateTimeExpiration,
      ) async {
    final Generator ticket = Generator(paper, profile);
    List<int> bytes = [];

    bytes += ticket.text(folioumber,
        styles: const PosStyles(
          align: PosAlign.left,
          bold: true,
        ));

    // Print image
    final ByteData data = await rootBundle.load('assets/images/enGrandeApuestas.png');
    final Uint8List imageBytes = data.buffer.asUint8List();
    final image = decodeImage(imageBytes);
    bytes += ticket.image(image!, align: PosAlign.center);

    //Header
    bytes += ticket.text(titulo,
        styles: const PosStyles(
          align: PosAlign.left, bold: true, fontType: PosFontType.fontB
        ));
    bytes += ticket.text(headerText,
        styles: const PosStyles(
          align: PosAlign.left,
            bold: true, fontType: PosFontType.fontB
        ));
    bytes += ticket.text(legalText,
        styles: const PosStyles(
          align: PosAlign.left,
            bold: true, fontType: PosFontType.fontB
        ));

    bytes += ticket.hr();
    bytes += ticket.row([
      PosColumn(text: 'FECHA', width: 3),
      PosColumn(
          text: dateTimeCreate, width: 3, styles: const PosStyles(align: PosAlign.left)),
      PosColumn(text: 'CREDITOS', width: 3),
      PosColumn(
          text: ticketAmount.toString(), width: 3, styles: const PosStyles(align: PosAlign.left)),
    ]);

    bytes += ticket.row([
      PosColumn(text: 'NUM TIQUETE', width: 3),
      PosColumn(
          text: ticketNumber, width: 3, styles: const PosStyles(align: PosAlign.left)),
      PosColumn(text: 'LOCAL', width: 3),
      PosColumn(
          text: local, width: 3, styles: const PosStyles(align: PosAlign.left)),
    ]);

    bytes += ticket.hr();

    bytes += ticket.text("CODIGO",styles: const PosStyles(
        align: PosAlign.center,width: PosTextSize.size3,));
    bytes += ticket.text(ticketID,
        styles: const PosStyles(
          align: PosAlign.center,
          height: PosTextSize.size5,
          bold: true,
          fontType: PosFontType.fontB
    ));

    // Print QR Code using native function
    bytes += ticket.qrcode(ticketNumber, align: PosAlign.center);

    bytes += ticket.text("VENCE: $dateTimeExpiration", linesAfter: 1,styles: const PosStyles(
        align: PosAlign.left,width: PosTextSize.size3,));

    bytes += ticket.text("* El mal funcionamiento de las maquinas anula las jugadas y pagos.",
        containsChinese: true, styles: const PosStyles(fontType: PosFontType.fontB));
    bytes += ticket.text("* Este tiquete es un medio de almacenamiento de la informacion ",
        containsChinese: true);
    bytes += ticket.text("  transaccional y sirve para registrar depositos y retiros, ",
        containsChinese: true);
    bytes += ticket.text("  equivalente en pesos a los creditos de juego.",
        containsChinese: true);
    bytes += ticket.text("* El derecho a cobrar el valor de los créditos relacionados en ",
        containsChinese: true);
    bytes += ticket.text("  este tiquete estaran habilitados hasta",
        containsChinese: true);
    bytes += ticket.text("  la fecha indicada de vencimiento.",
        containsChinese: true);
    bytes += ticket.text("* El pago del tiquete solo se efectuara en el establecimiento ",
        containsChinese: true);
    bytes += ticket.text("  donde se emitio. El pago de premios promocionales/acumulados",
        containsChinese: true);
    bytes += ticket.text("  se realizara directamente por la empresa ",
        containsChinese: true);
    bytes += ticket.text("  $titulo, si usted es ganador",
        containsChinese: true);
    bytes += ticket.text("  abstengase de cobrar su premio en el establecimiento.",
        containsChinese: true);

    bytes += ticket.text("* Este tiquete debera tener la informacion legible, y al momento ",
        containsChinese: true);
    bytes += ticket.text("  de presentarse debe estar en las mejores condiciones.",
        containsChinese: true);

    bytes += ticket.text("* Para mas informacion visite www.engrande.com",
        containsChinese: true);
    bytes += ticket.text('* "Juega bien. Ser responsable es parte del juego"',
        containsChinese: true);
    bytes += ticket.text('* "Jugar sin control causa adiccion. El juego es entretenimiento,',
        containsChinese: true);
    bytes += ticket.text('  juega con moderacion".',
        containsChinese: true);
    bytes += ticket.text("* Prohibida la venta a menores de edad.",
        containsChinese: true);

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
/*
    bytes += ticket.text('889  Watson Lane',
        styles: PosStyles(align: PosAlign.center));
    bytes += ticket.text('New Braunfels, TX',
        styles: PosStyles(align: PosAlign.center));
    bytes += ticket.text('Tel: 830-221-1234',
        styles: PosStyles(align: PosAlign.center));
    bytes += ticket.text('Web: www.example.com',
        styles: PosStyles(align: PosAlign.center), linesAfter: 1);

 */

    /*
    bytes += ticket.hr();
    bytes += ticket.row([
      PosColumn(text: 'Qty', width: 1),
      PosColumn(text: 'Item', width: 4),
      PosColumn(
          text: 'Price', width: 2, styles: PosStyles(align: PosAlign.right)),
      PosColumn(
          text: 'Total', width: 2, styles: PosStyles(align: PosAlign.right)),
    ]);

    bytes += ticket.row([
      PosColumn(text: '2', width: 1),
      PosColumn(text: 'ONION RINGS', width: 4),
      PosColumn(
          text: '0.99', width: 2, styles: PosStyles(align: PosAlign.right)),
      PosColumn(
          text: '1.98', width: 2, styles: PosStyles(align: PosAlign.right)),
    ]);
    bytes += ticket.row([
      PosColumn(text: '1', width: 1),
      PosColumn(text: 'PIZZA', width: 4),
      PosColumn(
          text: '3.45', width: 2, styles: PosStyles(align: PosAlign.right)),
      PosColumn(
          text: '3.45', width: 2, styles: PosStyles(align: PosAlign.right)),
    ]);
    bytes += ticket.row([
      PosColumn(text: '1', width: 1),
      PosColumn(text: 'SPRING ROLLS', width: 4),
      PosColumn(
          text: '2.99', width: 2, styles: PosStyles(align: PosAlign.right)),
      PosColumn(
          text: '2.99', width: 2, styles: PosStyles(align: PosAlign.right)),
    ]);
    bytes += ticket.row([
      PosColumn(text: '3', width: 1),
      PosColumn(text: 'CRUNCHY STICKS', width: 4),
      PosColumn(
          text: '0.85', width: 2, styles: PosStyles(align: PosAlign.right)),
      PosColumn(
          text: '2.55', width: 2, styles: PosStyles(align: PosAlign.right)),
    ]);
    bytes += ticket.hr();

    bytes += ticket.row([
      PosColumn(
          text: 'TOTAL',
          width: 6,
          styles: PosStyles(
            height: PosTextSize.size2,
            width: PosTextSize.size2,
          )),
      PosColumn(
          text: '\$10.97',
          width: 6,
          styles: PosStyles(
            align: PosAlign.right,
            height: PosTextSize.size2,
            width: PosTextSize.size2,
          )),
    ]);

    bytes += ticket.hr(ch: '=', linesAfter: 1);

    bytes += ticket.row([
      PosColumn(
          text: 'Cash',
          width: 7,
          styles: PosStyles(align: PosAlign.right, width: PosTextSize.size2)),
      PosColumn(
          text: '\$15.00',
          width: 5,
          styles: PosStyles(align: PosAlign.right, width: PosTextSize.size2)),
    ]);
    bytes += ticket.row([
      PosColumn(
          text: 'Change',
          width: 7,
          styles: PosStyles(align: PosAlign.right, width: PosTextSize.size2)),
      PosColumn(
          text: '\$4.03',
          width: 5,
          styles: PosStyles(align: PosAlign.right, width: PosTextSize.size2)),
    ]);

     */

    // Print QR Code from image
    // try {
    //   const String qrData = 'example.com';
    //   const double qrSize = 200;
    //   final uiImg = await QrPainter(
    //     data: qrData,
    //     version: QrVersions.auto,
    //     gapless: false,
    //   ).toImageData(qrSize);
    //   final dir = await getTemporaryDirectory();
    //   final pathName = '${dir.path}/qr_tmp.png';
    //   final qrFile = File(pathName);
    //   final imgFile = await qrFile.writeAsBytes(uiImg.buffer.asUint8List());
    //   final img = decodeImage(imgFile.readAsBytesSync());

    //   bytes += ticket.image(img);
    // } catch (e) {
    //   print(e);
    // }
/*
    // Print QR Code using native function
    bytes += ticket.qrcode('https://www.google.com.mx');

    bytes += ticket.feed(2);
    bytes += ticket.text('Thank you!',
        styles: PosStyles(align: PosAlign.center, bold: true));

    final now = DateTime.now();
    final formatter = DateFormat('MM/dd/yyyy H:m');
    final String timestamp = formatter.format(now);
    bytes += ticket.text(timestamp,
        styles: PosStyles(align: PosAlign.center), linesAfter: 2);
 */

    bytes += ticket.feed(4);
    ticket.cut();
    return bytes;
  }

  Future<List<int>> testTicket(
      PaperSize paper, CapabilityProfile profile) async {
    final Generator generator = Generator(paper, profile);
    List<int> bytes = [];

    bytes += generator.text(
        'Regular: aA bB cC dD eE fF gG hH iI jJ kK lL mM nN oO pP qQ rR sS tT uU vV wW xX yY zZ');
    // bytes += generator.text('Special 1: àÀ èÈ éÉ ûÛ üÜ çÇ ôÔ',
    //     styles: PosStyles(codeTable: PosCodeTable.westEur));
    // bytes += generator.text('Special 2: blåbærgrød',
    //     styles: PosStyles(codeTable: PosCodeTable.westEur));

    bytes += generator.text('Bold text', styles: const PosStyles(bold: true));
    bytes += generator.text('Reverse text', styles: const PosStyles(reverse: true));
    bytes += generator.text('Underlined text',
        styles: const PosStyles(underline: true), linesAfter: 1);
    bytes +=
        generator.text('Align left', styles: const PosStyles(align: PosAlign.left));
    bytes += generator.text('Align center',
        styles: const PosStyles(align: PosAlign.center));
    bytes += generator.text('Align right',
        styles: const PosStyles(align: PosAlign.right), linesAfter: 1);

    bytes += generator.row([
      PosColumn(
        text: 'col3',
        width: 3,
        styles: const PosStyles(align: PosAlign.center, underline: true),
      ),
      PosColumn(
        text: 'col6',
        width: 6,
        styles: const PosStyles(align: PosAlign.center, underline: true),
      ),
      PosColumn(
        text: 'col3',
        width: 3,
        styles: const PosStyles(align: PosAlign.center, underline: true),
      ),
    ]);

    bytes += generator.text('Text size 200%',
        styles: const PosStyles(
          height: PosTextSize.size2,
          width: PosTextSize.size2,
        ));

    // Print image
    final ByteData data = await rootBundle.load('assets/logo.png');
    final Uint8List buf = data.buffer.asUint8List();
    final image = decodeImage(buf)!;
    bytes += generator.image(image);
    // Print image using alternative commands
    // bytes += generator.imageRaster(image);
    // bytes += generator.imageRaster(image, imageFn: PosImageFn.graphics);

    // Print barcode
    final List<int> barData = [1, 2, 3, 4, 5, 6, 7, 8, 9, 0, 4];
    bytes += generator.barcode(Barcode.upcA(barData));

    // Print mixed (chinese + latin) text. Only for printers supporting Kanji mode
    // bytes += generator.text(
    //   'hello ! 中文字 # world @ éphémère &',
    //   styles: PosStyles(codeTable: PosCodeTable.westEur),
    //   containsChinese: true,
    // );

    bytes += generator.feed(2);

    bytes += generator.cut();
    return bytes;
  }
}
