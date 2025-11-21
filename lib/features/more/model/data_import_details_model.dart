import 'dart:convert';

class DataImportDetailsModel {
  bool? success;
  String? message;
  List<Datum>? data;

  DataImportDetailsModel({
    this.success,
    this.message,
    this.data,
  });

  DataImportDetailsModel copyWith({
    bool? success,
    String? message,
    List<Datum>? data,
  }) =>
      DataImportDetailsModel(
        success: success ?? this.success,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory DataImportDetailsModel.fromRawJson(String str) =>
      DataImportDetailsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DataImportDetailsModel.fromJson(Map<String, dynamic> json) =>
      DataImportDetailsModel(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class Datum {
  int? id;
  dynamic documentNumber;
  dynamic date;
  dynamic customerName;
  dynamic quantity;
  dynamic label;
  dynamic unitPrice;
  dynamic amountHt;
  dynamic amountTtc;
  String? slug;
  String? status;

  Datum({
    this.id,
    this.documentNumber,
    this.date,
    this.customerName,
    this.quantity,
    this.label,
    this.unitPrice,
    this.amountHt,
    this.amountTtc,
    this.slug,
    this.status,
  });

  Datum copyWith({
    int? id,
    dynamic documentNumber,
    dynamic date,
    dynamic customerName,
    dynamic quantity,
    dynamic label,
    dynamic unitPrice,
    dynamic amountHt,
    dynamic amountTtc,
    String? slug,
    String? status,
  }) =>
      Datum(
        id: id ?? this.id,
        documentNumber: documentNumber ?? this.documentNumber,
        date: date ?? this.date,
        customerName: customerName ?? this.customerName,
        quantity: quantity ?? this.quantity,
        label: label ?? this.label,
        unitPrice: unitPrice ?? this.unitPrice,
        amountHt: amountHt ?? this.amountHt,
        amountTtc: amountTtc ?? this.amountTtc,
        slug: slug ?? this.slug,
        status: status ?? this.status,
      );

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        documentNumber: json["document_number"],
        date: json["date"],
        customerName: json["customer_name"],
        quantity: json["quantity"],
        label: json["label"],
        unitPrice: json["unit_price"],
        amountHt: json["amount_ht"],
        amountTtc: json["amount_ttc"],
        slug: json["slug"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "document_number": documentNumber,
        "date": date,
        "customer_name": customerName,
        "quantity": quantity,
        "label": label,
        "unit_price": unitPrice,
        "amount_ht": amountHt,
        "amount_ttc": amountTtc,
        "slug": slug,
        "status": status,
      };
}
