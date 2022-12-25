class Banco {
  int idBanco;
  String banco;
  int bin;
  String pais;

  Banco(this.idBanco, this.banco, this.bin, this.pais);

  static Banco? fromJson(dynamic json) {
    if (json == null) {
      return null;
    } else {
      return Banco(json["idBanco"] as int, json["banco"] as String,
          json["bin"] as int, json["pais"] as String);
    }
  }

  Map toJson() {
    return {
      "idBanco": idBanco,
      "banco": banco,
      "bin": bin,
      "pais": pais,
    };
  }

  @override
  String toString() {
    return 'Banco{idBanco: $idBanco, banco: $banco, bin: $bin, pais: $pais}';
  }
}
