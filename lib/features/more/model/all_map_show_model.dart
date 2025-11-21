import 'dart:convert';

class AllMapShowModel {
  bool? status;
  String? message;
  int? code;
  List<Datum>? data;

  AllMapShowModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  AllMapShowModel copyWith({
    bool? status,
    String? message,
    int? code,
    List<Datum>? data,
  }) =>
      AllMapShowModel(
        status: status ?? this.status,
        message: message ?? this.message,
        code: code ?? this.code,
        data: data ?? this.data,
      );

  factory AllMapShowModel.fromRawJson(String str) =>
      AllMapShowModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AllMapShowModel.fromJson(Map<String, dynamic> json) =>
      AllMapShowModel(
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
  String? ownerName;
  String? companyName;
  String? address;
  double? latitude;
  double? longitude;
  ContactType? contactType;

  Datum({
    this.id,
    this.ownerName,
    this.companyName,
    this.address,
    this.latitude,
    this.longitude,
    this.contactType,
  });

  Datum copyWith({
    int? id,
    String? ownerName,
    String? companyName,
    String? address,
    double? latitude,
    double? longitude,
    ContactType? contactType,
  }) =>
      Datum(
        id: id ?? this.id,
        ownerName: ownerName ?? this.ownerName,
        companyName: companyName ?? this.companyName,
        address: address ?? this.address,
        latitude: latitude ?? this.latitude,
        longitude: longitude ?? this.longitude,
        contactType: contactType ?? this.contactType,
      );

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        ownerName: json["owner_name"],
        companyName: json["company_name"],
        address: json["address"],
        latitude: json["latitude"]?.toDouble(),
        longitude: json["longitude"]?.toDouble(),
        contactType: contactTypeValues.map[json["contact_type"]]!,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "owner_name": ownerName,
        "company_name": companyName,
        "address": address,
        "latitude": latitude,
        "longitude": longitude,
        "contact_type": contactTypeValues.reverse[contactType],
      };
}

enum ContactType { CUSTOMER, INACTIVE, PROSPECT }

final contactTypeValues = EnumValues({
  "customer": ContactType.CUSTOMER,
  "inactive": ContactType.INACTIVE,
  "prospect": ContactType.PROSPECT
});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
