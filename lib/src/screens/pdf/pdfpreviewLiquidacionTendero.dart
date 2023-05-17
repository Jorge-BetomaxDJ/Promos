// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:printing/printing.dart';

import '../../components/responsesSOAP/report_liquidacion_tendero_response.dart';
import '../../constants.dart';
import 'pdfexportLiquidacionTendero.dart';

class PdfPreviewPageLiquidacionTendero extends StatelessWidget {
  final TableL primeraTabla;
  final List<TableL> listaTablas;
  const PdfPreviewPageLiquidacionTendero(
      {Key? key, required this.primeraTabla, required this.listaTablas})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PDF LIQUIDACION TENDERO'),
        backgroundColor: kColorHead,
      ),
      body: PdfPreview(
        build: (context) =>
            makePdfLiquidacionTendero(primeraTabla, listaTablas),
        pdfFileName: "Liquidacion Tendero",
        //scrollViewDecoration: new BoxDecoration(color: Colors.greenAccent),
        //pdfPreviewPageDecoration: new BoxDecoration(color: Colors.green),
        //useActions: false,
        //actions: [PdfPrintAction(), PdfShareAction()],
      ),
      backgroundColor: kColorHead,
      drawerScrimColor: kColorHead,
    );
  }
}
