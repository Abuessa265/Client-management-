import 'dart:convert';

class CustomerListHomeModel {
  bool? status;
  String? message;
  int? code;
  List<Datum>? data;

  CustomerListHomeModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  CustomerListHomeModel copyWith({
    bool? status,
    String? message,
    int? code,
    List<Datum>? data,
  }) =>
      CustomerListHomeModel(
        status: status ?? this.status,
        message: message ?? this.message,
        code: code ?? this.code,
        data: data ?? this.data,
      );

  factory CustomerListHomeModel.fromRawJson(String str) =>
      CustomerListHomeModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CustomerListHomeModel.fromJson(Map<String, dynamic> json) =>
      CustomerListHomeModel(
        status: json["status"],
        message: json["message"],
        code: json["code"],
        data: json["data"] == null
            ? []
            : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "code": code,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class Datum {
  int? id;
  String? companyName;

  Datum({
    this.id,
    this.companyName,
  });

  Datum copyWith({
    int? id,
    String? companyName,
  }) =>
      Datum(
        id: id ?? this.id,
        companyName: companyName ?? this.companyName,
      );

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        companyName: json["company_name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "company_name": companyName,
      };
}
