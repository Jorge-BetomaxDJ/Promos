import 'package:promos/src/components/entities/beneficiario.dart';
import 'package:promos/src/components/entities/cuenta_bancaria.dart';

import 'camera_arguments.dart';
import 'entities/type_document.dart';

class ContratacionArguments {
  List<CameraArguments> cameraArguments;
  List<TypeDocument> typeDocuments;
  Beneficiario beneficiario;
  CuentaBancaria cuentaPago;
  late String cvv;

  ContratacionArguments(this.cameraArguments, this.typeDocuments,
      this.beneficiario, this.cuentaPago);

  @override
  String toString() {
    return 'ContratacionArguments{cameraArguments: $cameraArguments, typeDocuments: $typeDocuments, beneficiario: $beneficiario, cuentaPago: $cuentaPago}';
  }
}
