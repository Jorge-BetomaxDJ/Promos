class ExchangeratesapiResponse {
  String base;
  String date;
  Rate rates;

  ExchangeratesapiResponse(this.base, this.date, this.rates);

  factory ExchangeratesapiResponse.fromJson(dynamic json) {
    return ExchangeratesapiResponse(json["base"] as String,
        json["date"] as String, Rate.fromJson(json["rates"]));
  }

  @override
  String toString() {
    return 'ExchangeratesapiRequest{base: $base, date: $date, rates: $rates}';
  }
}

class Rate {
  double mxn;

  Rate(this.mxn);

  factory Rate.fromJson(dynamic json) {
    return Rate(json["MXN"] as double);
  }

  @override
  String toString() {
    return 'Rate{mxn: $mxn}';
  }
}
