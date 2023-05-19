// ignore_for_file: non_constant_identifier_names, file_names

import 'dart:typed_data';

import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/widgets.dart';

import '../../components/responsesSOAP/report_product_detail_ticket_result.dart';

Future<Uint8List> makePdfProductDetailTicket(List<TableL> listaTablas) async {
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
                    Text("REPORTE LIQUIDACION TENDERO"),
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
              //border: TableBorder.all(color: PdfColors.black),
              children: [
                ...listaTablas.map(
                  (e) => TableRow(
                    children: [
                      PaddedText(e.name.toString()),
                      PaddedText(e.value),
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
