import 'dart:convert';
import 'package:promos/src/components/requests/upload_documents_request.dart';
import 'package:http/http.dart';
import '../util.dart';

class UploadDocumentsService {
  Future<Response?> uploadDocuments(RequestUploadDocuments request) async {
    var url = Uri.parse(Util.URL_BASE + "/documentos/cargaClientes");
    try {
      final response = await post(url,
          headers: {"Content-Type": "application/json"},
          body: jsonEncode(request));

      return response;
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<Response?> uploadDocumentsBeneficiario(
      RequestUploadDocuments request) async {
    var url = Uri.parse(Util.URL_BASE + "/documentos/cargaBeneficiarios");
    try {
      final response = await post(url,
          headers: {"Content-Type": "application/json"},
          body: jsonEncode(request));

      return response;
    } catch (e) {
      print(e);
      return null;
    }
  }
}
