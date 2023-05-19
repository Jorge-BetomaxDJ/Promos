// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:printing/printing.dart';

import '../../components/responsesSOAP/report_product_detail_ticket_result.dart';
import '../../constants.dart';
import 'pdfexportPreviewDetail.dart';

class PdfPreviewProductDetailTicket extends StatelessWidget {
  final List<TableL> listaTablas;
  const PdfPreviewProductDetailTicket({Key? key, required this.listaTablas})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PDF LIQUIDACION TENDERO'),
        backgroundColor: kColorHead,
      ),
      body: PdfPreview(
        build: (context) => makePdfProductDetailTicket(listaTablas),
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
