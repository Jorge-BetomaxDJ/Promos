import 'body.dart';

class Envelope {
  Envelope({
    this.body,
  });

  late Body? body;

  factory Envelope.fromJson(Map<String, dynamic> json) => Envelope(
        body: Body.fromJson(json["Body"]),
      );

  Map<String, dynamic> toJson() => {
        "Body": body!.toJson(),
      };
}
