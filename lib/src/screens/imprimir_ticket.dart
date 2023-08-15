// ignore_for_file: library_private_types_in_public_api

import 'dart:convert';
import 'dart:ui';

import 'package:bluetooth_print/bluetooth_print.dart';
import 'package:bluetooth_print/bluetooth_print_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../components/responsesSOAP/ticket_result.dart';
import '../components/util.dart';
import '../constants.dart';

class ImprimirTicket extends StatefulWidget {
  final CreateNewTicketResult createNewTicketResult;
  const ImprimirTicket(
    this.createNewTicketResult, {
    Key? key,
  }) : super(key: key);

  @override
  // ignore: no_logic_in_create_state
  _ImprimirTicket createState() => _ImprimirTicket(createNewTicketResult);
}

class _ImprimirTicket extends State<ImprimirTicket> {
  CreateNewTicketResult createNewTicketResult;
  String? _nombreImpresora = "";

  BluetoothPrint bluetoothPrint = BluetoothPrint.instance;

  bool _connected = false;
  BluetoothDevice? _device;
  String tips = 'Ningún dispositivo se conecta';

  _ImprimirTicket(this.createNewTicketResult);

  @override
  void initState() {
    super.initState();
    _consultarConfiguracion();

    WidgetsBinding.instance.addPostFrameCallback((_) => initBluetooth());
  }

  @override
  Future<void> dispose() async {
    super.dispose();
    await bluetoothPrint.disconnect();
  }

  /*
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

   */

  // Platform messages are asynchronous, so we initialize in an async method.
  Future<void> initBluetooth() async {
    bluetoothPrint.startScan(timeout: const Duration(seconds: 4));

    bool isConnected = await bluetoothPrint.isConnected ?? false;

    bluetoothPrint.state.listen((state) {
      if (kDebugMode) {
        print('******************* cur device status: $state');
      }

      switch (state) {
        case BluetoothPrint.CONNECTED:
          setState(() {
            _connected = true;
            tips = 'Conectado';
          });
          break;
        case BluetoothPrint.DISCONNECTED:
          setState(() {
            _connected = false;
            tips = 'Desconectado';
          });
          break;
        default:
          break;
      }
    });

    if (!mounted) return;

    if (isConnected) {
      setState(() {
        _connected = true;
      });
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
      body: RefreshIndicator(
        onRefresh: () =>
            bluetoothPrint.startScan(timeout: const Duration(seconds: 4)),
        child: SingleChildScrollView(
          child: Column(
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Text(tips,
                        style:
                            const TextStyle(color: Colors.white, fontSize: 20)),
                  ),
                ],
              ),
              const Divider(),
              StreamBuilder<List<BluetoothDevice>>(
                stream: bluetoothPrint.scanResults,
                initialData: const [],
                builder: (c, snapshot) => Column(
                  children: snapshot.data!
                      .map((d) => ListTile(
                            tileColor: Colors.white,
                            title: Text(d.name ?? ''),
                            subtitle: Text(d.address ?? ''),
                            onTap: () async {
                              setState(() {
                                _device = d;
                              });
                            },
                            trailing:
                                _device != null && _device!.address == d.address
                                    ? const Icon(
                                        Icons.check,
                                        color: Colors.green,
                                      )
                                    : null,
                          ))
                      .toList(),
                ),
              ),
              const Divider(),
              Container(
                padding: const EdgeInsets.fromLTRB(20, 5, 20, 10),
                child: Column(
                  children: <Widget>[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        OutlinedButton(
                          style: OutlinedButton.styleFrom(
                              shape: const StadiumBorder(),
                              side: const BorderSide(
                                  width: 2, color: Colors.green),
                              backgroundColor: kColorGreenButton,
                              fixedSize: const Size.fromHeight(50)),
                          onPressed: _connected
                              ? null
                              : () async {
                                  if (_device != null &&
                                      _device!.address != null) {
                                    setState(() {
                                      tips = 'Conectando...';
                                    });
                                    await bluetoothPrint.connect(_device!);
                                  } else {
                                    setState(() {
                                      tips =
                                          'Por favor seleccione el dispositivo';
                                    });
                                    if (kDebugMode) {
                                      print(
                                          'Por favor seleccione el dispositivo');
                                    }
                                  }
                                },
                          child: const Text('Conectar',
                              style:
                                  TextStyle(color: Colors.white, fontSize: 25)),
                        ),
                        const SizedBox(width: 10.0),
                        OutlinedButton(
                          style: OutlinedButton.styleFrom(
                              shape: const StadiumBorder(),
                              side: const BorderSide(
                                  width: 2, color: Colors.green),
                              backgroundColor: kColorBTNRojoB,
                              fixedSize: const Size.fromHeight(50)),
                          onPressed: _connected
                              ? () async {
                                  setState(() {
                                    tips = 'Desconectando...';
                                  });
                                  await bluetoothPrint.disconnect();
                                }
                              : null,
                          child: const Text('Desconectar',
                              style:
                                  TextStyle(color: Colors.white, fontSize: 25)),
                        ),
                      ],
                    ),
                    const Divider(),
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                          shape: const StadiumBorder(),
                          backgroundColor: kColorBTNAzulB,
                          foregroundColor: kColorBTNAzulL,
                          fixedSize: const Size.fromHeight(70),
                          disabledBackgroundColor: Colors.grey,
                          disabledForegroundColor: Colors.blueGrey),
                      onPressed: _connected
                          ? () async {
                              Map<String, dynamic> config = {};

                              List<LineText> list = await ticketEnGrande(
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

                              await bluetoothPrint.printLabel(config, list);
                            }
                          : null,
                      child: const Text('Imprimir Ticket',
                          style: TextStyle(fontSize: 25)),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
      floatingActionButton: StreamBuilder<bool>(
        stream: bluetoothPrint.isScanning,
        initialData: false,
        builder: (c, snapshot) {
          if (snapshot.data == true) {
            return FloatingActionButton(
              onPressed: () => bluetoothPrint.stopScan(),
              backgroundColor: Colors.red,
              child: const Icon(Icons.stop),
            );
          } else {
            return FloatingActionButton(
                child: const Icon(Icons.search),
                onPressed: () => bluetoothPrint.startScan(
                    timeout: const Duration(seconds: 4)));
          }
        },
      ),
    );
  }

  Future<void> _consultarConfiguracion() async {
    _nombreImpresora = await Util.storage.read(key: "nombreImpresora");
    if (kDebugMode) {
      print(_nombreImpresora);
    }
  }

  Future<List<LineText>> ticketEnGrande(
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
    //List<int> bytes = [];
    List<LineText> list = [];

    ByteData data = await rootBundle.load("assets/images/enGrandeApuestas.png");
    List<int> imageBytes =
        data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
    String base64Image = base64Encode(imageBytes);
    list.add(LineText(
        type: LineText.TYPE_IMAGE,
        width: 400,
        align: LineText.ALIGN_RIGHT,
        content: base64Image,
        linefeed: 1));

    list.add(LineText(
        type: LineText.TYPE_TEXT,
        content: '**********************************************',
        weight: 1, //grosor de letra (negrita)
        align: LineText.ALIGN_CENTER,
        linefeed: 1));

    list.add(LineText(
        type: LineText.TYPE_TEXT,
        content: folioumber,
        weight: 1,
        align: LineText.ALIGN_CENTER,
        fontZoom: 2,
        linefeed: 1));

    list.add(LineText(
        type: LineText.TYPE_TEXT,
        content: titulo,
        weight: 1,
        align: LineText.ALIGN_CENTER,
        fontZoom: 2,
        linefeed: 1));
    list.add(LineText(linefeed: 1));

    list.add(LineText(
        type: LineText.TYPE_TEXT,
        content: headerText,
        align: LineText.ALIGN_LEFT,
        linefeed: 1));
    list.add(LineText(
        type: LineText.TYPE_TEXT,
        content: legalText,
        align: LineText.ALIGN_LEFT,
        linefeed: 1));
    list.add(LineText(linefeed: 1));

    list.add(LineText(
        type: LineText.TYPE_TEXT,
        content: 'FECHA:     $dateTimeCreate',
        align: LineText.ALIGN_LEFT,
        linefeed: 1));
    list.add(LineText(
        type: LineText.TYPE_TEXT,
        content: 'CREDITOS:    $ticketAmount',
        align: LineText.ALIGN_LEFT,
        linefeed: 1));
    list.add(LineText(
        type: LineText.TYPE_TEXT,
        content: 'NUM TIQUETE: $ticketNumber ',
        align: LineText.ALIGN_LEFT,
        linefeed: 1));
    list.add(LineText(
        type: LineText.TYPE_TEXT,
        content: 'LOCAL:       $local',
        align: LineText.ALIGN_LEFT,
        linefeed: 1));
    list.add(LineText(
        type: LineText.TYPE_TEXT,
        content: "CODIGO: $ticketID",
        align: LineText.ALIGN_CENTER,
        linefeed: 1));

    // Print QR Code from image
    // try {

    ByteData qr = await toQrImageData(ticketNumber);
    List<int> imageBytesQR =
        qr.buffer.asUint8List(qr.offsetInBytes, qr.lengthInBytes);
    String base64ImageQR = base64Encode(imageBytesQR);
    list.add(LineText(
        type: LineText.TYPE_IMAGE,
        width: 370,
        align: LineText.ALIGN_CENTER,
        content: base64ImageQR,
        linefeed: 1));

    //list.add(LineText(
    //type: LineText.TYPE_QRCODE,
    //content: ticketNumber,
    //size: 30,
    //align: LineText.ALIGN_CENTER,
    //linefeed: 1));

    list.add(LineText(
        type: LineText.TYPE_TEXT,
        content: '**********************************************',
        weight: 1,
        align: LineText.ALIGN_CENTER,
        linefeed: 1));
    list.add(LineText(linefeed: 1));

    list.add(LineText(
        type: LineText.TYPE_TEXT,
        content:
            '* El mal funcionamiento de las maquinas anula las jugadas y pagos.',
        linefeed: 1));
    list.add(LineText(
        type: LineText.TYPE_TEXT,
        content:
            '* Este tiquete es un medio de almacenamiento de la informacion transaccional y sirve para registrar depositos y retiros, equivalente en pesos a los creditos de juego.',
        linefeed: 1));
    list.add(LineText(
        type: LineText.TYPE_TEXT,
        content:
            '* El derecho a cobrar el valor de los creditos relacionados en  este tiquete estaran habilitados hasta la fecha indicada de vencimiento.',
        linefeed: 1));
    list.add(LineText(
        type: LineText.TYPE_TEXT,
        content:
            '* El pago del tiquete solo se efectuara en el establecimiento donde se emitio. El pago de premios promocionales/acumulados se realizara directamente por la empresa $titulo, si usted es ganador  abstengase de cobrar su premio en el establecimiento.',
        linefeed: 1));
    list.add(LineText(
        type: LineText.TYPE_TEXT,
        content:
            '* Este tiquete debera tener la informacion legible, y al momento  de presentarse debe estar en las mejores condiciones.',
        linefeed: 1));
    list.add(LineText(
        type: LineText.TYPE_TEXT,
        content: '* Para mas informacion visite www.engrande.com',
        linefeed: 1));
    list.add(LineText(
        type: LineText.TYPE_TEXT,
        content: '* "Juega bien. Ser responsable es parte del juego"',
        linefeed: 1));
    list.add(LineText(
        type: LineText.TYPE_TEXT,
        content:
            '* "Jugar sin control causa adiccion. El juego es entretenimiento, juega con moderacion".',
        linefeed: 1));
    list.add(LineText(
        type: LineText.TYPE_TEXT,
        content: '* Prohibida la venta a menores de edad.',
        linefeed: 1));

    ByteData data2 = await rootBundle.load("assets/images/footer.png");
    List<int> imageBytes2 =
        data2.buffer.asUint8List(data2.offsetInBytes, data2.lengthInBytes);
    String base64Image2 = base64Encode(imageBytes2);
    list.add(LineText(
        type: LineText.TYPE_IMAGE,
        width: 370,
        height: 300,
        align: LineText.ALIGN_CENTER,
        content: base64Image2,
        linefeed: 1));

    list.add(LineText(linefeed: 1));
    list.add(LineText(linefeed: 1));

    return list;
  }

  Future<ByteData> toQrImageData(String text) async {
    try {
      final image = await QrPainter(
              data: text,
              version: QrVersions.auto,
              gapless: false,
              //eyeStyle: QrEyeStyle(color: Colors.white),
              // ignore: deprecated_member_use
              color: Colors.white,
              // ignore: deprecated_member_use
              emptyColor: Colors.black
              //color: hexToColor('#000000'),
              //emptyColor: hexToColor('#ffffff'),
              )
          .toImage(200);
      final a = await image.toByteData(format: ImageByteFormat.png);
      //return a!.buffer.asUint8List();
      return a!;
    } catch (e) {
      rethrow;
    }
  }
}
