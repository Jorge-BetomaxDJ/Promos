import 'login_result.dart';

class LoginResponse {
  LoginResponse({
    this.loginResult,
  });

  late LoginResult? loginResult;

  factory LoginResponse.fromJson(Map<String, dynamic> json) => LoginResponse(
        loginResult: LoginResult.fromJson(json["LoginResult"]),
      );

  Map<String, dynamic> toJson() => {
        "LoginResult": loginResult!.toJson(),
      };
}
