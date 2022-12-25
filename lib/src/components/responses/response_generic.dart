class ResponseGeneric {
  String status;
  String message;

  ResponseGeneric(this.status, this.message);
  static ResponseGeneric? fromJson(dynamic json) {
    if (json["status"] is String) {
      return ResponseGeneric(
          json["status"] as String, json["message"] as String);
    } else if (json["status"] is bool) {
      return ResponseGeneric(
          json["status"].toString(), json["message"] as String);
    }
    return null;
  }
}
