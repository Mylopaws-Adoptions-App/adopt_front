import 'dart:convert';

Failure failureFromJson(String str) => Failure.fromJson(json.decode(str));

String failureToJson(Failure data) => json.encode(data.toJson());

class Failure {
  Failure({
    this.error,
    this.statusCode,
  });

  String? error;
  int? statusCode;

  factory Failure.fromJson(Map<String, dynamic> json) => Failure(
    error: json["error"],
    statusCode: json["statusCode"],
  );

  Map<String, dynamic> toJson() => {
    "error": error,
    "statusCode": statusCode,
  };
}
