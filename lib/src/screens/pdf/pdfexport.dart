// ignore_for_file: non_constant_identifier_names

import 'dart:typed_data';

import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart';

import '../../components/responsesSOAP/report_product_detail_result.dart';

Future<Uint8List> makePdf(
    ReportProductDetailResult reportProductDetailResult) async {
  final pdf = Document();
  final imageLogo = MemoryImage(
      (await rootBundle.load('assets/images/enGrandeApuestas.png'))
          .buffer
          .asUint8List());
  pdf.addPage(
    Page(
      build: (context) {
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    Text("Reporte de detalle de productos"),
                  ],
                  crossAxisAlignment: CrossAxisAlignment.start,
                ),
                SizedBox(
                  height: 150,
                  width: 150,
                  child: Image(imageLogo),
                )
              ],
            ),
            Container(height: 50),
            Table(
              border: TableBorder.all(color: PdfColors.black),
              children: [
                TableRow(
                  children: [
                    PaddedText('Descripcion'),
                    PaddedText('Vendidos'),
                    PaddedText('Pagados'),
                    PaddedText('Diferencia'),
                  ],
                ),
                ...reportProductDetailResult.diffgram!.newDataSet!.table!.map(
                  (e) => TableRow(
                    children: [
                      PaddedText(e.description),
                      PaddedText(e.tktInTdv != "" ? "\$${e.tktInTdv}" : ""),
                      PaddedText(e.tktOutTdv != "" ? "\$${e.tktOutTdv}" : ""),
                      PaddedText(e.netWinTdv != "" ? "\$${e.netWinTdv}" : ""),
                    ],
                  ),
                ),
              ],
            ),
          ],
        );
      },
    ),
  );
  return pdf.save();
}

Widget PaddedText(
  final String text, {
  final TextAlign align = TextAlign.left,
}) =>
    Padding(
      padding: const EdgeInsets.all(10),
      child: Text(
        text,
        textAlign: align,
      ),
    );
