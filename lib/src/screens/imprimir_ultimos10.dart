// ignore_for_file: prefer_interpolation_to_compose_strings

import 'dart:convert';

import 'package:bluetooth_print/bluetooth_print.dart';
import 'package:bluetooth_print/bluetooth_print_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../components/responsesSOAP/GetLastTop10TicketCreatesResult.dart';
import '../components/util.dart';
import '../constants.dart';

class ImprimirUltimos10 extends StatefulWidget {
  final GetLastTop10TicketCreatesResult lastTop10TicketResult;
  const ImprimirUltimos10(
    this.lastTop10TicketResult, {
    Key? key,
  }) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api, no_logic_in_create_state
  _ImprimirUltimos10 createState() => _ImprimirUltimos10(lastTop10TicketResult);
}

class _ImprimirUltimos10 extends State<ImprimirUltimos10> {
  GetLastTop10TicketCreatesResult lastTop10TicketResult;
  String? _nombreImpresora = "";

  BluetoothPrint bluetoothPrint = BluetoothPrint.instance;

  bool _connected = false;
  BluetoothDevice? _device;
  String tips = 'Ningún dispositivo se conecta';

  _ImprimirUltimos10(this.lastTop10TicketResult);

  @override
  void initState() {
    super.initState();
    _consultarConfiguracion();

    WidgetsBinding.instance.addPostFrameCallback((_) => initBluetooth());

    if (kDebugMode) {
      print("Numero de tikets: " +
          lastTop10TicketResult.diffgram!.newDataSet!.table!.length.toString());
    }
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

                              List<LineText> list =
                                  await ticketEnGrande(lastTop10TicketResult);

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
    GetLastTop10TicketCreatesResult lastTop10TicketResult,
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

    for (var element in lastTop10TicketResult.diffgram!.newDataSet!.table!) {
      list.add(LineText(
          type: LineText.TYPE_TEXT,
          content: 'TICKET NUMBER: ' + element.ticketNumber,
          linefeed: 1));
      list.add(LineText(
          type: LineText.TYPE_TEXT,
          content: 'DATE CREATE: ${element.datetimeCreate}',
          linefeed: 1));
      list.add(LineText(
          type: LineText.TYPE_TEXT,
          content: 'NAME STATUS: ${element.currentStatusName}',
          linefeed: 1));
      list.add(LineText(
          type: LineText.TYPE_TEXT,
          content: 'AMOUNT: ${element.amount}    AREA: ${element.area}',
          linefeed: 1));
      list.add(LineText(
          type: LineText.TYPE_TEXT,
          content: 'AMOUNT CURRENT: ${element.amountCurrentBalance}',
          linefeed: 1));
      list.add(LineText(
          type: LineText.TYPE_TEXT,
          content: 'AMOUNT CASHIER: ${element.amountCashierPaid}',
          linefeed: 1));
      list.add(LineText(
          type: LineText.TYPE_TEXT,
          content: '==============================',
          weight: 1,
          align: LineText.ALIGN_CENTER,
          linefeed: 1));
    }

    // Print image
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
}
