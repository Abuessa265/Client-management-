import 'dart:convert';

class ProspectTastingDetailsModel {
  bool? status;
  String? message;
  int? code;
  Data? data;

  ProspectTastingDetailsModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  ProspectTastingDetailsModel copyWith({
    bool? status,
    String? message,
    int? code,
    Data? data,
  }) =>
      ProspectTastingDetailsModel(
        status: status ?? this.status,
        message: message ?? this.message,
        code: code ?? this.code,
        data: data ?? this.data,
      );

  factory ProspectTastingDetailsModel.fromRawJson(String str) =>
      ProspectTastingDetailsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProspectTastingDetailsModel.fromJson(Map<String, dynamic> json) =>
      ProspectTastingDetailsModel(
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
  Tasting? tasting;
  List<ProductList>? productList;

  Data({
    this.tasting,
    this.productList,
  });

  Data copyWith({
    Tasting? tasting,
    List<ProductList>? productList,
  }) =>
      Data(
        tasting: tasting ?? this.tasting,
        productList: productList ?? this.productList,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        tasting:
            json["tasting"] == null ? null : Tasting.fromJson(json["tasting"]),
        productList: json["product_list"] == null
            ? []
            : List<ProductList>.from(
                json["product_list"]!.map((x) => ProductList.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "tasting": tasting?.toJson(),
        "product_list": productList == null
            ? []
            : List<dynamic>.from(productList!.map((x) => x.toJson())),
      };
}

class ProductList {
  int? id;
  String? wineName;

  ProductList({
    this.id,
    this.wineName,
  });

  ProductList copyWith({
    int? id,
    String? wineName,
  }) =>
      ProductList(
        id: id ?? this.id,
        wineName: wineName ?? this.wineName,
      );

  factory ProductList.fromRawJson(String str) =>
      ProductList.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductList.fromJson(Map<String, dynamic> json) => ProductList(
        id: json["id"],
        wineName: json["wine_name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "wine_name": wineName,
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
