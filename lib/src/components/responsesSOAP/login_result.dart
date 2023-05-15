// To parse this JSON data, do
//
//     final welcome8 = welcome8FromJson(jsonString);


class LoginResult {
  LoginResult({
    this.sessionId,
    this.success,
    this.errorCode,
    this.errorMessage,
    this.appOptionsCurrentUser,
    this.valuesCatalog,
  });

  int? sessionId;
  bool? success;
  int? errorCode;
  String? errorMessage;
  AppOptionsCurrentUser? appOptionsCurrentUser;
  ValuesCatalog? valuesCatalog;

  factory LoginResult.fromJson(Map<String, dynamic> json) => LoginResult(
    sessionId: int.parse(json["SessionID"]),
    success: json["Success"] == 'true',
    errorCode: int.parse(json["ErrorCode"]),
    errorMessage: json["ErrorMessage"],
    appOptionsCurrentUser: json["AppOptionsCurrentUser"] != null ? AppOptionsCurrentUser.fromJson(json["AppOptionsCurrentUser"] ) : null ,
    valuesCatalog: json["ValuesCatalog"] != null ? ValuesCatalog.fromJson(json["ValuesCatalog"]) : null,
  );

  Map<String, dynamic> toJson() => {
    "SessionID": sessionId,
    "Success": success,
    "ErrorCode": errorCode,
    "ErrorMessage": errorMessage,
    "AppOptionsCurrentUser": appOptionsCurrentUser?.toJson(),
    "ValuesCatalog": valuesCatalog?.toJson(),
  };
}

class AppOptionsCurrentUser {
  AppOptionsCurrentUser({
    this.appOptions,
  });

  List<dynamic>? appOptions;

  factory AppOptionsCurrentUser.fromJson(Map<String, dynamic> json) => AppOptionsCurrentUser(
    appOptions: List<dynamic>.from(json['AppOptions'] == null ? [] : json["AppOptions"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "AppOptions": List<dynamic>.from(appOptions!.map((x) => x)),
  };
}

class AppOptionClass {
  AppOptionClass({
    this.idAppOption,
  });

  int? idAppOption;

  factory AppOptionClass.fromJson(Map<String, dynamic> json) => AppOptionClass(
    idAppOption: int.parse(json["IDAppOption"]),
  );

  Map<String, dynamic> toJson() => {
    "IDAppOption": idAppOption,
  };
}

class ValuesCatalog {
  ValuesCatalog({
    this.appValueItem,
  });

  List<dynamic>? appValueItem;

  factory ValuesCatalog.fromJson(Map<String, dynamic> json) => ValuesCatalog(
    appValueItem: List<dynamic>.from(json['AppValueItem'] == null ? [] : json["AppValueItem"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "AppValueItem": List<dynamic>.from(appValueItem!.map((x) => x)),
  };
}

class AppValueItemClass {
  AppValueItemClass({
    this.idValue,
    this.amount,
    this.label,
    this.description,
  });

  int? idValue;
  int? amount;
  int? label;
  String? description;

  factory AppValueItemClass.fromJson(Map<String, dynamic> json) => AppValueItemClass(
    idValue: int.parse(json["IDValue"]),
    amount: int.parse(json["Amount"]),
    label: int.parse(json["Label"]),
    description: json["Description"],
  );

  Map<String, dynamic> toJson() => {
    "IDValue": idValue,
    "Amount": amount,
    "Label": label,
    "Description": description,
  };
}
