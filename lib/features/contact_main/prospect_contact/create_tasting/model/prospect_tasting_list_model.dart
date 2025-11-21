import 'dart:convert';

class ProspectTastingListModel {
  bool? status;
  String? message;
  int? code;
  Data? data;

  ProspectTastingListModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  ProspectTastingListModel copyWith({
    bool? status,
    String? message,
    int? code,
    Data? data,
  }) =>
      ProspectTastingListModel(
        status: status ?? this.status,
        message: message ?? this.message,
        code: code ?? this.code,
        data: data ?? this.data,
      );

  factory ProspectTastingListModel.fromRawJson(String str) =>
      ProspectTastingListModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProspectTastingListModel.fromJson(Map<String, dynamic> json) =>
      ProspectTastingListModel(
        status: json["status"],
        message: json["message"],
        code: json["code"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "code": code,
        "data": data?.toJson(),
      };
}

class Data {
  List<Tasting>? tasting;
  Pagination? pagination;

  Data({
    this.tasting,
    this.pagination,
  });

  Data copyWith({
    List<Tasting>? tasting,
    Pagination? pagination,
  }) =>
      Data(
        tasting: tasting ?? this.tasting,
        pagination: pagination ?? this.pagination,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        tasting: json["Tasting"] == null
            ? []
            : List<Tasting>.from(
                json["Tasting"]!.map((x) => Tasting.fromJson(x))),
        pagination: json["pagination"] == null
            ? null
            : Pagination.fromJson(json["pagination"]),
      );

  Map<String, dynamic> toJson() => {
        "Tasting": tasting == null
            ? []
            : List<dynamic>.from(tasting!.map((x) => x.toJson())),
        "pagination": pagination?.toJson(),
      };
}

class Pagination {
  int? currentPage;
  int? perPage;
  int? total;

  Pagination({
    this.currentPage,
    this.perPage,
    this.total,
  });

  Pagination copyWith({
    int? currentPage,
    int? perPage,
    int? total,
  }) =>
      Pagination(
        currentPage: currentPage ?? this.currentPage,
        perPage: perPage ?? this.perPage,
        total: total ?? this.total,
      );

  factory Pagination.fromRawJson(String str) =>
      Pagination.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Pagination.fromJson(Map<String, dynamic> json) => Pagination(
        currentPage: json["current_page"],
        perPage: json["per_page"],
        total: json["total"],
      );

  Map<String, dynamic> toJson() => {
        "current_page": currentPage,
        "per_page": perPage,
        "total": total,
      };
}

class Tasting {
  int? id;
  String? name;
  DateTime? date;
  String? time;
  String? description;
  String? type;
  String? status;
  DateTime? createdAt;

  Tasting({
    this.id,
    this.name,
    this.date,
    this.time,
    this.description,
    this.type,
    this.status,
    this.createdAt,
  });

  Tasting copyWith({
    int? id,
    String? name,
    DateTime? date,
    String? time,
    String? description,
    String? type,
    String? status,
    DateTime? createdAt,
  }) =>
      Tasting(
        id: id ?? this.id,
        name: name ?? this.name,
        date: date ?? this.date,
        time: time ?? this.time,
        description: description ?? this.description,
        type: type ?? this.type,
        status: status ?? this.status,
        createdAt: createdAt ?? this.createdAt,
      );

  factory Tasting.fromRawJson(String str) => Tasting.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Tasting.fromJson(Map<String, dynamic> json) => Tasting(
        id: json["id"],
        name: json["name"],
        date: json["date"] == null ? null : DateTime.parse(json["date"]),
        time: json["time"],
        description: json["description"],
        type: json["type"],
        status: json["status"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "date": date?.toIso8601String(),
        "time": time,
        "description": description,
        "type": type,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
      };
}
