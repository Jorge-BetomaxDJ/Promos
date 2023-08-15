// ignore_for_file: file_names

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart' hide Image;
import 'package:flutter/services.dart';
import 'package:flutter_blue/flutter_blue.dart';
import 'package:flutter_esc_pos_utils/flutter_esc_pos_utils.dart';
// ignore: depend_on_referenced_packages
import 'package:image/image.dart';

import '../components/blue_print.dart';
import '../components/responsesSOAP/ticket_result.dart';
import '../components/util.dart';
import '../constants.dart';

FlutterBlue flutterBlue = FlutterBlue.instance;

class ImprimirTicketPagadoV extends StatefulWidget {
  final CreateNewTicketResult createNewTicketResult;
  const ImprimirTicketPagadoV(
    this.createNewTicketResult, {
    Key? key,
  }) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api, no_logic_in_create_state
  _ImprimirTicketPagadoV createState() =>
      // ignore: no_logic_in_create_state
      _ImprimirTicketPagadoV(createNewTicketResult);
}

class _ImprimirTicketPagadoV extends State<ImprimirTicketPagadoV> {
  CreateNewTicketResult createNewTicketResult;
  List<ScanResult>? scanResult;
  String? _nombreImpresora = "";

  _ImprimirTicketPagadoV(this.createNewTicketResult);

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
    bytes += ticket.image(image!, align: PosAlign.right);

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
    bytes += ticket.text('FECHA:    $dateTimeCreate');
    bytes += ticket.text('CREDITOS: $ticketAmount');

    bytes += ticket.text('NUM TIQUETE: $ticketNumber');
    bytes += ticket.text('SERIE:       $folioSerie');

    /*
    bytes += ticket.row([
      PosColumn(text: 'FECHA', width: 3),
      PosColumn(
          text: dateTimeCreate,
          width: 3,
          styles: const PosStyles(align: PosAlign.left)),
      PosColumn(text: 'CREDITOS', width: 3),
      PosColumn(
          text: itcketAmount.toString(),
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

     */

    bytes += ticket.hr();

    bytes +=
        ticket.text("CODIGO: $ticketID", styles: const PosStyles(bold: true));

    bytes += ticket.text("VALOR PAGADO: $ticketAmount",
        styles: const PosStyles(
            align: PosAlign.left,
            width: PosTextSize.size3,
            bold: true,
            fontType: PosFontType.fontB));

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
  }
}
