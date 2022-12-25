import 'package:http/http.dart';

import '../util.dart';

class ExchangeratesapiService {
  Future<Response?> getChange() async {
    var url = Uri.parse(
        "https://api.exchangeratesapi.io/latest?base=USD&symbols=MXN");

    try {
      final response = await get(url);
      return response;
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<Response?> getChangeLocal() async {
    var url = Uri.parse(Util.URL_BASE + "/getValueDolar");

    try {
      final response = await get(url);
      return response;
    } catch (e) {
      print(e);
      return null;
    }
  }
}
