import 'dart:convert';

class CustomerContactClientDetailsModel {
  bool? status;
  String? message;
  int? code;
  Data? data;

  CustomerContactClientDetailsModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  CustomerContactClientDetailsModel copyWith({
    bool? status,
    String? message,
    int? code,
    Data? data,
  }) =>
      CustomerContactClientDetailsModel(
        status: status ?? this.status,
        message: message ?? this.message,
        code: code ?? this.code,
        data: data ?? this.data,
      );

  factory CustomerContactClientDetailsModel.fromRawJson(String str) =>
      CustomerContactClientDetailsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CustomerContactClientDetailsModel.fromJson(Map<String, dynamic> json) =>
      CustomerContactClientDetailsModel(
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
  Customer? customer;
  List<Tag>? tag;
  int? tagCount;

  Data({
    this.customer,
    this.tag,
    this.tagCount,
  });

  Data copyWith({
    Customer? customer,
    List<Tag>? tag,
    int? tagCount,
  }) =>
      Data(
        customer: customer ?? this.customer,
        tag: tag ?? this.tag,
        tagCount: tagCount ?? this.tagCount,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        customer: json["customer"] == null
            ? null
            : Customer.fromJson(json["customer"]),
        tag: json["tag"] == null
            ? []
            : List<Tag>.from(json["tag"]!.map((x) => Tag.fromJson(x))),
        tagCount: json["tagCount"],
      );

  Map<String, dynamic> toJson() => {
        "customer": customer?.toJson(),
        "tag":
            tag == null ? [] : List<dynamic>.from(tag!.map((x) => x.toJson())),
        "tagCount": tagCount,
      };
}

class Customer {
  int? id;
  String? contactType;
  String? companyName;
  String? ownerName;
  String? address;
  String? city;
  String? zipCode;
  String? phone;
  String? email;
  String? website;
  String? description;

  Customer({
    this.id,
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
  });

  Customer copyWith({
    int? id,
    String? contactType,
    String? companyName,
    String? ownerName,
    String? address,
    String? city,
    String? zipCode,
    String? phone,
    String? email,
    String? website,
    String? description,
  }) =>
      Customer(
        id: id ?? this.id,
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
      );

  factory Customer.fromRawJson(String str) =>
      Customer.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Customer.fromJson(Map<String, dynamic> json) => Customer(
        id: json["id"],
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
      );

  Map<String, dynamic> toJson() => {
        "id": id,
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
      };
}

class Tag {
  int? id;
  String? name;
  String? color;

  Tag({
    this.id,
    this.name,
    this.color,
  });

  Tag copyWith({
    int? id,
    String? name,
    String? color,
  }) =>
      Tag(
        id: id ?? this.id,
        name: name ?? this.name,
        color: color ?? this.color,
      );

  factory Tag.fromRawJson(String str) => Tag.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Tag.fromJson(Map<String, dynamic> json) => Tag(
        id: json["id"],
        name: json["name"],
        color: json["color"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "color": color,
      };
}
