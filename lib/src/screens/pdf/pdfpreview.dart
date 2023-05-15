import 'package:flutter/material.dart';
import 'package:printing/printing.dart';
import 'package:promos/src/screens/pdf/pdfexport.dart';

import '../../components/responsesSOAP/report_product_detail_result.dart';
import '../../constants.dart';

class PdfPreviewPage extends StatelessWidget {
  final ReportProductDetailResult reportProductDetailResult;
  const PdfPreviewPage({Key? key, required this.reportProductDetailResult})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PDF'),
        backgroundColor: kColorHead,
      ),
      body: PdfPreview(
        build: (context) => makePdf(reportProductDetailResult),
        pdfFileName: "Detalle Productos",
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
