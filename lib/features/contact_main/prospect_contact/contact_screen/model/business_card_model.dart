import 'dart:convert';

class BusinessCardModel {
  String? message;
  Data? data;

  BusinessCardModel({
    this.message,
    this.data,
  });

  BusinessCardModel copyWith({
    String? message,
    Data? data,
  }) =>
      BusinessCardModel(
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory BusinessCardModel.fromRawJson(String str) =>
      BusinessCardModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory BusinessCardModel.fromJson(Map<String, dynamic> json) =>
      BusinessCardModel(
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "data": data?.toJson(),
      };
}

class Data {
  String? contactType;
  String? companyName;
  String? ownerName;
  dynamic address;
  String? city;
  String? zipCode;
  dynamic phone;
  String? email;
  dynamic website;
  dynamic description;
  dynamic longitude;
  dynamic latitude;
  int? id;

  Data({
    this.contactType,
    this.companyName,
    this.ownerName,
    this.address,
    this.city,
    this.zipCode,
    this.phone,
    this.email,
    this.website,
    this.description,
    this.longitude,
    this.latitude,
    this.id,
  });

  Data copyWith({
    String? contactType,
    String? companyName,
    String? ownerName,
    dynamic address,
    String? city,
    String? zipCode,
    dynamic phone,
    String? email,
    dynamic website,
    dynamic description,
    dynamic longitude,
    dynamic latitude,
    int? id,
  }) =>
      Data(
        contactType: contactType ?? this.contactType,
        companyName: companyName ?? this.companyName,
        ownerName: ownerName ?? this.ownerName,
        address: address ?? this.address,
        city: city ?? this.city,
        zipCode: zipCode ?? this.zipCode,
        phone: phone ?? this.phone,
        email: email ?? this.email,
        website: website ?? this.website,
        description: description ?? this.description,
        longitude: longitude ?? this.longitude,
        latitude: latitude ?? this.latitude,
        id: id ?? this.id,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        contactType: json["contact_type"],
        companyName: json["company_name"],
        ownerName: json["owner_name"],
        address: json["address"],
        city: json["city"],
        zipCode: json["zip_code"],
        phone: json["phone"],
        email: json["email"],
        website: json["website"],
        description: json["description"],
        longitude: json["longitude"],
        latitude: json["latitude"],
        id: json["id"],
      );

  Map<String, dynamic> toJson() => {
        "contact_type": contactType,
        "company_name": companyName,
        "owner_name": ownerName,
        "address": address,
        "city": city,
        "zip_code": zipCode,
        "phone": phone,
        "email": email,
        "website": website,
        "description": description,
        "longitude": longitude,
        "latitude": latitude,
        "id": id,
      };
}
