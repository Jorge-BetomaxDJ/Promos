import 'package:promos/src/components/entities/cliente_register.dart';

class VerifyCodeArguments {
  ClienteRegister? clienteRegister;
  int? telefono;
  int tipo;

  VerifyCodeArguments(this.clienteRegister, this.telefono, this.tipo);
}
