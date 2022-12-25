import 'login_response.dart';

class Body {
  Body({
    this.loginResponse,
  });

  late LoginResponse? loginResponse;

  factory Body.fromJson(Map<String, dynamic> json) => Body(
        loginResponse: LoginResponse.fromJson(json["LoginResponse"]),
      );

  Map<String, dynamic> toJson() => {"LoginResponse": loginResponse!.toJson()};
}
