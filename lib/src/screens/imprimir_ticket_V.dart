// ignore_for_file: library_private_types_in_public_api, file_names

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart' hide Image;
import 'package:flutter/services.dart';
import 'package:flutter_blue/flutter_blue.dart';
import 'package:flutter_esc_pos_utils/flutter_esc_pos_utils.dart';
// ignore: depend_on_referenced_packages
import 'package:image/image.dart';
import 'package:intl/intl.dart';

import '../components/blue_print.dart';
import '../components/responsesSOAP/ticket_result.dart';
import '../components/util.dart';
import '../constants.dart';

FlutterBlue flutterBlue = FlutterBlue.instance;

class ImprimirTicketV extends StatefulWidget {
  final CreateNewTicketResult createNewTicketResult;
  const ImprimirTicketV(
    this.createNewTicketResult, {
    Key? key,
  }) : super(key: key);

  @override
  // ignore: no_logic_in_create_state
  _ImprimirTicketV createState() => _ImprimirTicketV(createNewTicketResult);
}

class _ImprimirTicketV extends State<ImprimirTicketV> {
  CreateNewTicketResult createNewTicketResult;
  List<ScanResult>? scanResult;
  String? _nombreImpresora = "";

  _ImprimirTicketV(this.createNewTicketResult);

  @override
  void initState() {
    super.initState();
    _consultarConfiguracion();
    findDevices();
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

    // TODO Don't forget to choose printer's paper
    const PaperSize paper = PaperSize.mm58;
    final profile = await CapabilityProfile.load();

    // TEST PRINT
    //final tiket = await testTicket(paper, profile);

    // DEMO RECEIPT
    //final tiket = await demoReceipt(paper, profile);

    final tiket = await ticketEnGrande(
        paper,
        profile,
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
    bytes +=
        generator.text('Reverse text', styles: const PosStyles(reverse: true));
    bytes += generator.text('Underlined text',
        styles: const PosStyles(underline: true), linesAfter: 1);
    bytes += generator.text('Align left',
        styles: const PosStyles(align: PosAlign.left));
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
/*
    // Print image
    final ByteData data = await rootBundle.load('assets/logo_en_grande.png');
    final Uint8List imageBytes = data.buffer.asUint8List();
    final image = decodeImage(imageBytes);
    bytes += ticket.image(image!);

 */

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
          text: 'Price',
          width: 2,
          styles: const PosStyles(align: PosAlign.right)),
      PosColumn(
          text: 'Total',
          width: 2,
          styles: const PosStyles(align: PosAlign.right)),
    ]);

    bytes += ticket.row([
      PosColumn(text: '2', width: 1),
      PosColumn(text: 'ONION RINGS', width: 7),
      PosColumn(
          text: '0.99',
          width: 2,
          styles: const PosStyles(align: PosAlign.right)),
      PosColumn(
          text: '1.98',
          width: 2,
          styles: const PosStyles(align: PosAlign.right)),
    ]);
    bytes += ticket.row([
      PosColumn(text: '1', width: 1),
      PosColumn(text: 'PIZZA', width: 7),
      PosColumn(
          text: '3.45',
          width: 2,
          styles: const PosStyles(align: PosAlign.right)),
      PosColumn(
          text: '3.45',
          width: 2,
          styles: const PosStyles(align: PosAlign.right)),
    ]);
    bytes += ticket.row([
      PosColumn(text: '1', width: 1),
      PosColumn(text: 'SPRING ROLLS', width: 7),
      PosColumn(
          text: '2.99',
          width: 2,
          styles: const PosStyles(align: PosAlign.right)),
      PosColumn(
          text: '2.99',
          width: 2,
          styles: const PosStyles(align: PosAlign.right)),
    ]);
    bytes += ticket.row([
      PosColumn(text: '3', width: 1),
      PosColumn(text: 'CRUNCHY STICKS', width: 7),
      PosColumn(
          text: '0.85',
          width: 2,
          styles: const PosStyles(align: PosAlign.right)),
      PosColumn(
          text: '2.55',
          width: 2,
          styles: const PosStyles(align: PosAlign.right)),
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
          styles:
              const PosStyles(align: PosAlign.right, width: PosTextSize.size2)),
      PosColumn(
          text: '\$15.00',
          width: 5,
          styles:
              const PosStyles(align: PosAlign.right, width: PosTextSize.size2)),
    ]);
    bytes += ticket.row([
      PosColumn(
          text: 'Change',
          width: 7,
          styles:
              const PosStyles(align: PosAlign.right, width: PosTextSize.size2)),
      PosColumn(
          text: '\$4.03',
          width: 5,
          styles:
              const PosStyles(align: PosAlign.right, width: PosTextSize.size2)),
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
    PaperSize paper,
    CapabilityProfile profile,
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

    // Print image
    final ByteData data =
        await rootBundle.load('assets/images/enGrandeApuestas.jpg');
    final Uint8List imageBytes = data.buffer.asUint8List();
    final image = decodeImage(imageBytes);
    bytes += ticket.image(image!, align: PosAlign.right);

    bytes += ticket.text(
      folioumber,
      styles: const PosStyles(
        bold: true,
      ),
    );

    //Header
    bytes += ticket.text(titulo, styles: const PosStyles(bold: true));
    bytes += ticket.text(headerText, styles: const PosStyles(bold: true));
    bytes += ticket.text(legalText, styles: const PosStyles(bold: true));

    bytes += ticket.hr();

    bytes += ticket.text('FECHA $dateTimeCreate CREDITOS $ticketAmount');
    bytes += ticket.text('NUM TIQUETE $ticketNumber LOCAL $local');

    /*
    bytes += ticket.row([
      PosColumn(text: 'FECHA', width: 3),
      PosColumn(text: dateTimeCreate, width: 3),
      PosColumn(text: 'CREDITOS', width: 3),
      PosColumn(text: ticketAmount.toString(), width: 3),
    ]);

    bytes += ticket.row([
      PosColumn(text: 'NUM TIQUETE', width: 3),
      PosColumn(text: ticketNumber, width: 3),
      PosColumn(text: 'LOCAL', width: 3),
      PosColumn(text: local, width: 3),
    ]);

     */

    bytes += ticket.hr();

    bytes +=
        ticket.text("CODIGO: $ticketID", styles: const PosStyles(bold: true));

    // Print QR Code using native function
    bytes += ticket.qrcode(ticketNumber, size: QRSize.size8);

    bytes += ticket.text("VENCE: $dateTimeExpiration");

    bytes += ticket.text(
        "* El mal funcionamiento de las maquinas anula las jugadas y pagos.");
    bytes += ticket.text(
        "* Este tiquete es un medio de almacenamiento de la informacion ");
    bytes += ticket
        .text("  transaccional y sirve para registrar depositos y retiros, ");
    bytes += ticket.text("  equivalente en pesos a los creditos de juego.");
    bytes += ticket.text(
        "* El derecho a cobrar el valor de los créditos relacionados en ");
    bytes += ticket.text("  este tiquete estaran habilitados hasta");
    bytes += ticket.text("  la fecha indicada de vencimiento.");
    bytes += ticket
        .text("* El pago del tiquete solo se efectuara en el establecimiento ");
    bytes += ticket
        .text("  donde se emitio. El pago de premios promocionales/acumulados");
    bytes += ticket.text("  se realizara directamente por la empresa ");
    bytes += ticket.text("  $titulo, si usted es ganador");
    bytes +=
        ticket.text("  abstengase de cobrar su premio en el establecimiento.");
    bytes += ticket.text(
        "* Este tiquete debera tener la informacion legible, y al momento ");
    bytes +=
        ticket.text("  de presentarse debe estar en las mejores condiciones.");

    bytes += ticket.text("* Para mas informacion visite www.engrande.com");
    bytes += ticket.text('* "Juega bien. Ser responsable es parte del juego"');
    bytes += ticket.text(
        '* "Jugar sin control causa adiccion. El juego es entretenimiento,');
    bytes += ticket.text('  juega con moderacion".');
    bytes += ticket.text("* Prohibida la venta a menores de edad.");

    // Print image
    final ByteData data1 = await rootBundle.load('assets/images/footer.png');
    final Uint8List imageBytes1 = data1.buffer.asUint8List();
    final image1 = decodeImage(imageBytes1);
    bytes += ticket.image(image1!);

    //bytes += ticket.feed(1);
    bytes += ticket.cut();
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
    bytes +=
        generator.text('Reverse text', styles: const PosStyles(reverse: true));
    bytes += generator.text('Underlined text',
        styles: const PosStyles(underline: true), linesAfter: 1);
    bytes += generator.text('Align left',
        styles: const PosStyles(align: PosAlign.left));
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

  Future<void> _consultarConfiguracion() async {
    _nombreImpresora = await Util.storage.read(key: "nombreImpresora");
    if (kDebugMode) {
      print(_nombreImpresora);
    }
  }
}
