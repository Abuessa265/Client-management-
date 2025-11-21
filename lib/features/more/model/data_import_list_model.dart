import 'dart:convert';

class DataImportListModel {
  bool? status;
  String? message;
  int? code;
  List<Datum>? data;

  DataImportListModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  DataImportListModel copyWith({
    bool? status,
    String? message,
    int? code,
    List<Datum>? data,
  }) =>
      DataImportListModel(
        status: status ?? this.status,
        message: message ?? this.message,
        code: code ?? this.code,
        data: data ?? this.data,
      );

  factory DataImportListModel.fromRawJson(String str) =>
      DataImportListModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DataImportListModel.fromJson(Map<String, dynamic> json) =>
      DataImportListModel(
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
  String? slug;
  int? totalRow;
  DateTime? createdAt;
  String? status;

  Datum({
    this.slug,
    this.totalRow,
    this.createdAt,
    this.status,
  });

  Datum copyWith({
    String? slug,
    int? totalRow,
    DateTime? createdAt,
    String? status,
  }) =>
      Datum(
        slug: slug ?? this.slug,
        totalRow: totalRow ?? this.totalRow,
        createdAt: createdAt ?? this.createdAt,
        status: status ?? this.status,
      );

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        slug: json["slug"],
        totalRow: json["total_row"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "slug": slug,
        "total_row": totalRow,
        "created_at": createdAt?.toIso8601String(),
        "status": status,
      };
}
