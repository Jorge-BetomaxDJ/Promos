import 'envelope.dart';

class ResponseLogin {
  ResponseLogin({
    this.envelope,
  });

  late Envelope? envelope;

  factory ResponseLogin.fromJson(Map<String, dynamic> json) => ResponseLogin(
        envelope: Envelope.fromJson(json["Envelope"]),
      );

  Map<String, dynamic> toJson() => {"Envelope": envelope!.toJson()};
}
