// ignore: file_names
// ignore_for_file: non_constant_identifier_names, file_names, duplicate_ignore

import 'dart:typed_data';

import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart';

import '../../components/responsesSOAP/report_liquidacion_tendero_response.dart';

Future<Uint8List> makePdfLiquidacionTendero(
    TableL primeraTabla, List<TableL> listaTablas) async {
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
                    Text("REPORTE LIQUIDACION DIARIA"),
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
                defaultVerticalAlignment: TableCellVerticalAlignment.full,
                children: [
                  TableRow(children: [
                    PaddedText(primeraTabla.gmSerialNumber),
                  ]),
                  TableRow(children: [
                    PaddedText("Inc Ti"),
                    PaddedText(primeraTabla.incTi.toString()),
                  ]),
                  TableRow(children: [
                    PaddedText("Inc To"),
                    PaddedText(primeraTabla.incTo.toString()),
                  ]),
                  TableRow(children: [
                    PaddedText("Medidor de Ganancias"),
                    PaddedText(primeraTabla.winMeter.toString()),
                  ]),
                  TableRow(children: [
                    PaddedText("ProgWAP"),
                    PaddedText(primeraTabla.progWap.toString()),
                  ]),
                  TableRow(children: [
                    PaddedText("colJuegosPart"),
                    PaddedText(primeraTabla.colJuegosPart.toString()),
                  ]),
                  TableRow(children: [
                    PaddedText("IVA"),
                    PaddedText(primeraTabla.iva.toString()),
                  ]),
                  TableRow(children: [
                    PaddedText("Conexion"),
                    PaddedText(primeraTabla.connection.toString()),
                  ]),
                  TableRow(children: [
                    PaddedText("Total Utilidad Operativa"),
                    PaddedText(primeraTabla.totalUtilidadOperativa.toString()),
                  ]),
                  TableRow(children: [
                    PaddedText("Total del Establecimiento"),
                    PaddedText(primeraTabla.totalEstablishmentPart.toString()),
                  ]),
                  TableRow(children: [
                    PaddedText("Porcentaje Establecimiento"),
                    PaddedText(primeraTabla.percentageEstablishment.toString()),
                  ]),
                  TableRow(children: [
                    PaddedText("Vendidos"),
                    PaddedText(primeraTabla.tktInTdv.toString()),
                  ]),
                  TableRow(children: [
                    PaddedText("Pagados"),
                    PaddedText(primeraTabla.tktOutTdv.toString()),
                  ]),
                  TableRow(children: [
                    PaddedText("Flotante"),
                    PaddedText(primeraTabla.tktFlotante.toString()),
                  ]),
                  TableRow(children: [
                    PaddedText("Diferencia"),
                    PaddedText(primeraTabla.winTktTdv.toString()),
                  ]),
                  TableRow(children: [
                    PaddedText("Establecimiento Parte Devengada"),
                    PaddedText(
                        primeraTabla.establishmentPartAccrued.toString()),
                  ]),
                  TableRow(children: [
                    PaddedText("Consignacion"),
                    PaddedText(primeraTabla.collectionOrConsignment.toString()),
                  ]),
                ]),
            Container(height: 50),
            Table(
              border: TableBorder.all(color: PdfColors.black),
              defaultVerticalAlignment: TableCellVerticalAlignment.full,
              children: [
                TableRow(
                  children: [
                    PaddedText('Numero Serie'),
                    PaddedText('Establecimiento'),
                    PaddedText('Inc Ti'),
                    PaddedText('Inc To'),
                    PaddedText('Medidor de Ganancias'),
                    PaddedText('ProgWAP'),
                    PaddedText('colJuegosPart'),
                    PaddedText('IVA'),
                    PaddedText('Conexion'),
                    PaddedText('Total Utilidad Operativa'),
                    PaddedText('Total del Establecimiento'),
                  ],
                ),
                ...listaTablas.map(
                  (e) => TableRow(
                    children: [
                      PaddedText(e.gmSerialNumber),
                      PaddedText(e.establishment!),
                      PaddedText(e.incTi!),
                      PaddedText(e.incTo!),
                      PaddedText(e.winMeter!),
                      PaddedText(e.progWap.toString()),
                      PaddedText(e.colJuegosPart.toString()),
                      PaddedText(e.iva!),
                      PaddedText(e.connection.toString()),
                      PaddedText(e.totalUtilidadOperativa.toString()),
                      PaddedText(e.totalEstablishmentPart.toString()),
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
  pdf.addPage(
    Page(
      build: (context) {
        return Column(
          children: [
            Table(
              border: TableBorder.all(color: PdfColors.black),
              defaultVerticalAlignment: TableCellVerticalAlignment.full,
              children: [
                TableRow(
                  children: [
                    PaddedText('Numero Serie'),
                    PaddedText('Establecimiento'),
                    PaddedText('Inc Ti'),
                    PaddedText('Inc To'),
                    PaddedText('Medidor de Ganancias'),
                  ],
                ),
                ...listaTablas.map(
                  (e) => TableRow(
                    children: [
                      PaddedText(e.gmSerialNumber),
                      PaddedText(e.establishment!),
                      PaddedText(e.incTi!),
                      PaddedText(e.incTo!),
                      PaddedText(e.winMeter!),
                    ],
                  ),
                ),
              ],
            ),
            Container(height: 50),
            Table(
              border: TableBorder.all(color: PdfColors.black),
              defaultVerticalAlignment: TableCellVerticalAlignment.full,
              children: [
                TableRow(
                  children: [
                    PaddedText('Numero Serie'),
                    PaddedText('Establecimiento'),
                    PaddedText('colJuegosPart'),
                    PaddedText('IVA'),
                    PaddedText('Conexion'),
                  ],
                ),
                ...listaTablas.map(
                  (e) => TableRow(
                    children: [
                      PaddedText(e.gmSerialNumber),
                      PaddedText(e.establishment!),
                      PaddedText(e.colJuegosPart.toString()),
                      PaddedText(e.iva!),
                      PaddedText(e.connection.toString()),
                    ],
                  ),
                ),
              ],
            ),
            Container(height: 50),
            Table(
              border: TableBorder.all(color: PdfColors.black),
              defaultVerticalAlignment: TableCellVerticalAlignment.full,
              children: [
                TableRow(
                  children: [
                    PaddedText('Numero Serie'),
                    PaddedText('Establecimiento'),
                    PaddedText('Total Utilidad Operativa'),
                    PaddedText('Total'),
                  ],
                ),
                ...listaTablas.map(
                  (e) => TableRow(
                    children: [
                      PaddedText(e.gmSerialNumber),
                      PaddedText(e.establishment!),
                      PaddedText(e.totalUtilidadOperativa.toString()),
                      PaddedText(e.totalEstablishmentPart.toString()),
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
      padding: const EdgeInsets.all(5),
      child: Text(
        text,
        textAlign: align,
      ),
    );
