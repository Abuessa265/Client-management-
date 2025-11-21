import 'dart:convert';

class CustomerContactClientModel {
  bool? status;
  String? message;
  int? code;
  Data? data;

  CustomerContactClientModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  CustomerContactClientModel copyWith({
    bool? status,
    String? message,
    int? code,
    Data? data,
  }) =>
      CustomerContactClientModel(
        status: status ?? this.status,
        message: message ?? this.message,
        code: code ?? this.code,
        data: data ?? this.data,
      );

  factory CustomerContactClientModel.fromRawJson(String str) =>
      CustomerContactClientModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CustomerContactClientModel.fromJson(Map<String, dynamic> json) =>
      CustomerContactClientModel(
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
  List<Customer>? customers;
  Pagination? pagination;

  Data({
    this.customers,
    this.pagination,
  });

  Data copyWith({
    List<Customer>? customers,
    Pagination? pagination,
  }) =>
      Data(
        customers: customers ?? this.customers,
        pagination: pagination ?? this.pagination,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        customers: json["customers"] == null
            ? []
            : List<Customer>.from(
                json["customers"]!.map((x) => Customer.fromJson(x))),
        pagination: json["pagination"] == null
            ? null
            : Pagination.fromJson(json["pagination"]),
      );

  Map<String, dynamic> toJson() => {
        "customers": customers == null
            ? []
            : List<dynamic>.from(customers!.map((x) => x.toJson())),
        "pagination": pagination?.toJson(),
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
  double? longitude;
  double? latitude;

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
    this.longitude,
    this.latitude,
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
    double? longitude,
    double? latitude,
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
        longitude: longitude ?? this.longitude,
        latitude: latitude ?? this.latitude,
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
        longitude: json["longitude"]?.toDouble(),
        latitude: json["latitude"]?.toDouble(),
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
        "longitude": longitude,
        "latitude": latitude,
      };
}

class Pagination {
  int? currentPage;
  int? lastPage;
  int? total;

  Pagination({
    this.currentPage,
    this.lastPage,
    this.total,
  });

  Pagination copyWith({
    int? currentPage,
    int? lastPage,
    int? total,
  }) =>
      Pagination(
        currentPage: currentPage ?? this.currentPage,
        lastPage: lastPage ?? this.lastPage,
        total: total ?? this.total,
      );

  factory Pagination.fromRawJson(String str) =>
      Pagination.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Pagination.fromJson(Map<String, dynamic> json) => Pagination(
        currentPage: json["current_page"],
        lastPage: json["last_page"],
        total: json["total"],
      );

  Map<String, dynamic> toJson() => {
        "current_page": currentPage,
        "last_page": lastPage,
        "total": total,
      };
}
