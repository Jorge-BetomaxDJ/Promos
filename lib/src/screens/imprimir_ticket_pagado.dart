// ignore_for_file: no_logic_in_create_state, duplicate_ignore

import 'dart:convert';

import 'package:bluetooth_print/bluetooth_print.dart';
import 'package:bluetooth_print/bluetooth_print_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../components/responsesSOAP/ticket_result.dart';
import '../components/util.dart';
import '../constants.dart';

class ImprimirTicketPagado extends StatefulWidget {
  final CreateNewTicketResult createNewTicketResult;
  const ImprimirTicketPagado(
    this.createNewTicketResult, {
    Key? key,
  }) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api, no_logic_in_create_state
  _ImprimirTicketPagado createState() =>
      _ImprimirTicketPagado(createNewTicketResult);
}

class _ImprimirTicketPagado extends State<ImprimirTicketPagado> {
  CreateNewTicketResult createNewTicketResult;
  String? _nombreImpresora = "";

  BluetoothPrint bluetoothPrint = BluetoothPrint.instance;

  bool _connected = false;
  BluetoothDevice? _device;
  String tips = 'Ningún dispositivo se conecta';

  _ImprimirTicketPagado(this.createNewTicketResult);

  @override
  void initState() {
    super.initState();
    _consultarConfiguracion();

    WidgetsBinding.instance.addPostFrameCallback((_) => initBluetooth());
  }

  @override
  void dispose() {
    super.dispose();
    bluetoothPrint.disconnect();
  }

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
                                createNewTicketResult.dateTimeCreate!,
                                createNewTicketResult.amountPaid!,
                                createNewTicketResult.ticketId!,
                                createNewTicketResult.ticketNumber!,
                                createNewTicketResult.folioNumber!,
                                createNewTicketResult.dateTimeCashierPaid!,
                                createNewTicketResult.folioSerie!,
                              );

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

  Future<List<LineText>> ticketEnGrande(
    String dateTimeCreate,
    int ticketAmount,
    String ticketID,
    String ticketNumber,
    String folioumber,
    String dateTimeCaiserPaid,
    String folioSerie,
  ) async {
    List<LineText> list = [];

    // Print image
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
        content: 'SERIE:       $folioSerie',
        align: LineText.ALIGN_LEFT,
        linefeed: 1));

    list.add(LineText(
        type: LineText.TYPE_TEXT,
        content: "CODIGO: $ticketID",
        align: LineText.ALIGN_CENTER,
        linefeed: 1));

    list.add(LineText(
        type: LineText.TYPE_TEXT,
        content: "VALOR PAGADO: $ticketAmount",
        align: LineText.ALIGN_CENTER,
        linefeed: 1));

    list.add(LineText(
        type: LineText.TYPE_TEXT,
        content: "FECHA PAGO: $dateTimeCaiserPaid",
        align: LineText.ALIGN_CENTER,
        linefeed: 1));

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
            '* El pago del tiquete solo se efectuara en el establecimiento donde se emitio. El pago de premios promocionales/acumulados se realizara directamente por la empresa, si usted es ganador  abstengase de cobrar su premio en el establecimiento.',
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

  Future<void> _consultarConfiguracion() async {
    _nombreImpresora = await Util.storage.read(key: "nombreImpresora");
    if (kDebugMode) {
      print(_nombreImpresora);
    }
  }
}
