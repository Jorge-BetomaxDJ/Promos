import '../entities/usuario.dart';

class LoginResponse {
  bool error;
  String token;
  String mensaje;
  Usuario? usuario;

  LoginResponse(this.error, this.token, this.mensaje, this.usuario);

  factory LoginResponse.fromJson(dynamic json) {
    return LoginResponse(json["error"] as bool, json["token"] as String,
        json["mensaje"] as String, Usuario.fromJson(json["usuario"]));
  }

  @override
  String toString() {
    return 'LoginResponse{error: $error, token: $token, mensaje: $mensaje, usuario: $usuario}';
  }
}
