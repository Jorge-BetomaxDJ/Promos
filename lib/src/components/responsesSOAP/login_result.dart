class LoginResult {
  LoginResult({
    this.sessionId,
    this.success,
    this.errorCode,
    this.errorMessage,
    //this.appOptionsCurrentUser,
  });

  late int? sessionId;
  late bool? success;
  late int? errorCode;
  late String? errorMessage;
  //AppOptionsCurrentUser appOptionsCurrentUser;

  factory LoginResult.fromJson(Map<String, dynamic> json) => LoginResult(
        sessionId: int.parse(json["SessionID"]),
        success: json["Success"].toLowerCase() == 'true',
        errorCode: int.parse(json["ErrorCode"]),
        errorMessage: json["ErrorMessage"],
        //appOptionsCurrentUser: AppOptionsCurrentUser.fromJson(json["AppOptionsCurrentUser"]),
      );

  Map<String, dynamic> toJson() => {
        "SessionID": sessionId,
        "Success": success,
        "ErrorCode": errorCode,
        "ErrorMessage": errorMessage,
        //"AppOptionsCurrentUser": appOptionsCurrentUser.toJson(),
      };

  @override
  String toString() {
    return 'LoginResult{sessionId: $sessionId, success: $success, errorCode: $errorCode, errorMessage: $errorMessage}';
  }
}
