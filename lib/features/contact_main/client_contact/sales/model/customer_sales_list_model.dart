import 'dart:convert';

class CustomerSalesListModel {
  bool? status;
  String? message;
  int? code;
  Data? data;

  CustomerSalesListModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  CustomerSalesListModel copyWith({
    bool? status,
    String? message,
    int? code,
    Data? data,
  }) =>
      CustomerSalesListModel(
        status: status ?? this.status,
        message: message ?? this.message,
        code: code ?? this.code,
        data: data ?? this.data,
      );

  factory CustomerSalesListModel.fromRawJson(String str) =>
      CustomerSalesListModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CustomerSalesListModel.fromJson(Map<String, dynamic> json) =>
      CustomerSalesListModel(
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
  List<Sale>? sales;
  Pagination? pagination;

  Data({
    this.sales,
    this.pagination,
  });

  Data copyWith({
    List<Sale>? sales,
    Pagination? pagination,
  }) =>
      Data(
        sales: sales ?? this.sales,
        pagination: pagination ?? this.pagination,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        sales: json["sales"] == null
            ? []
            : List<Sale>.from(json["sales"]!.map((x) => Sale.fromJson(x))),
        pagination: json["pagination"] == null
            ? null
            : Pagination.fromJson(json["pagination"]),
      );

  Map<String, dynamic> toJson() => {
        "sales": sales == null
            ? []
            : List<dynamic>.from(sales!.map((x) => x.toJson())),
        "pagination": pagination?.toJson(),
      };
}

class Pagination {
  int? currentPage;
  int? lastPage;
  int? perPage;
  int? total;

  Pagination({
    this.currentPage,
    this.lastPage,
    this.perPage,
    this.total,
  });

  Pagination copyWith({
    int? currentPage,
    int? lastPage,
    int? perPage,
    int? total,
  }) =>
      Pagination(
        currentPage: currentPage ?? this.currentPage,
        lastPage: lastPage ?? this.lastPage,
        perPage: perPage ?? this.perPage,
        total: total ?? this.total,
      );

  factory Pagination.fromRawJson(String str) =>
      Pagination.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Pagination.fromJson(Map<String, dynamic> json) => Pagination(
        currentPage: json["current_page"],
        lastPage: json["last_page"],
        perPage: json["per_page"],
        total: json["total"],
      );

  Map<String, dynamic> toJson() => {
        "current_page": currentPage,
        "last_page": lastPage,
        "per_page": perPage,
        "total": total,
      };
}

class Sale {
  int? id;
  DateTime? date;
  String? price;
  String? status;

  Sale({
    this.id,
    this.date,
    this.price,
    this.status,
  });

  Sale copyWith({
    int? id,
    DateTime? date,
    String? price,
    String? status,
  }) =>
      Sale(
        id: id ?? this.id,
        date: date ?? this.date,
        price: price ?? this.price,
        status: status ?? this.status,
      );

  factory Sale.fromRawJson(String str) => Sale.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Sale.fromJson(Map<String, dynamic> json) => Sale(
        id: json["id"],
        date: json["date"] == null ? null : DateTime.parse(json["date"]),
        price: json["price"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "date":
            "${date!.year.toString().padLeft(4, '0')}-${date!.month.toString().padLeft(2, '0')}-${date!.day.toString().padLeft(2, '0')}",
        "price": price,
        "status": status,
      };
}
