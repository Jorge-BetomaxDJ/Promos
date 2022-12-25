import 'package:promos/src/components/entities/status_bean.dart';
import 'package:promos/src/components/entities/type_document.dart';

class Documento {
  String documento;
  String fechaAprobacion;
  String fechaCarga;
  String formato;
  String observaciones;
  String numeroIdentificacion;
  StatusBean? statusBean;
  TypeDocument? tiposDocumento;

  Documento(this.documento, this.fechaAprobacion, this.fechaCarga, this.formato,
      this.observaciones, this.numeroIdentificacion, this.statusBean,
      [this.tiposDocumento]);

  static Documento? formJson(dynamic json) {
    return json == null
        ? null
        : Documento(
            json["documento"] as String,
            json["fechaAprobacion"] as String,
            json["fechaCarga"] as String,
            json["formato"] as String,
            json["observaciones"] as String,
            json["numeroIdentificacion"] as String,
            StatusBean.fromJson(json["statusBean"]),
            TypeDocument.fromJson(json["tiposDocumento"]));
  }

  Map toJson() {
    Map? statusBean =
        this.statusBean != null ? this.statusBean?.toJson() : null;
    Map? tiposDocumento =
        this.tiposDocumento != null ? this.tiposDocumento?.toJson() : null;
    return {
      "documento": documento,
      "fechaAprobacion": fechaAprobacion,
      "fechaCarga": fechaCarga,
      "formato": formato,
      "observaciones": observaciones,
      "numeroIdentificacion": numeroIdentificacion,
      "statusBean": statusBean,
      "tiposDocumento": tiposDocumento
    };
  }

  @override
  String toString() {
    return 'Documento{documento: $documento, fechaAprobacion: $fechaAprobacion, fechaCarga: $fechaCarga, formato: $formato, observaciones: $observaciones, numeroIdentificacion: $numeroIdentificacion, statusBean: $statusBean, tiposDocumento: $tiposDocumento}';
  }
}
