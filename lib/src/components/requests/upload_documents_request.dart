import 'document_request.dart';

class RequestUploadDocuments {
  String clave;
  List<DocumentRequest>? documentos;

  RequestUploadDocuments(this.clave, this.documentos);
  Map toJson() {
    List<Map>? documentos = this.documentos != null
        ? this.documentos?.map((e) => e.toJson()).toList()
        : null;

    return {"clave": clave, "documentos": documentos};
  }
}
