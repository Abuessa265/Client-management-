import 'dart:convert';

class SupportListModel {
  bool? status;
  String? message;
  List<Datum>? data;

  SupportListModel({
    this.status,
    this.message,
    this.data,
  });

  SupportListModel copyWith({
    bool? status,
    String? message,
    List<Datum>? data,
  }) =>
      SupportListModel(
        status: status ?? this.status,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory SupportListModel.fromRawJson(String str) =>
      SupportListModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SupportListModel.fromJson(Map<String, dynamic> json) =>
      SupportListModel(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class Datum {
  int? id;
  String? servicesName;

  Datum({
    this.id,
    this.servicesName,
  });

  Datum copyWith({
    int? id,
    String? servicesName,
  }) =>
      Datum(
        id: id ?? this.id,
        servicesName: servicesName ?? this.servicesName,
      );

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        servicesName: json["services_name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "services_name": servicesName,
      };
}
