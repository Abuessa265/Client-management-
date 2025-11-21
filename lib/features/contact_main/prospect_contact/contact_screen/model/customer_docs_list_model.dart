import 'dart:convert';

class CustomerDocsListModel {
  bool? status;
  String? message;
  int? code;
  Data? data;

  CustomerDocsListModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  CustomerDocsListModel copyWith({
    bool? status,
    String? message,
    int? code,
    Data? data,
  }) =>
      CustomerDocsListModel(
        status: status ?? this.status,
        message: message ?? this.message,
        code: code ?? this.code,
        data: data ?? this.data,
      );

  factory CustomerDocsListModel.fromRawJson(String str) =>
      CustomerDocsListModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CustomerDocsListModel.fromJson(Map<String, dynamic> json) =>
      CustomerDocsListModel(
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
  List<Document>? documents;
  Pagination? pagination;

  Data({
    this.documents,
    this.pagination,
  });

  Data copyWith({
    List<Document>? documents,
    Pagination? pagination,
  }) =>
      Data(
        documents: documents ?? this.documents,
        pagination: pagination ?? this.pagination,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        documents: json["documents"] == null
            ? []
            : List<Document>.from(
                json["documents"]!.map((x) => Document.fromJson(x))),
        pagination: json["pagination"] == null
            ? null
            : Pagination.fromJson(json["pagination"]),
      );

  Map<String, dynamic> toJson() => {
        "documents": documents == null
            ? []
            : List<dynamic>.from(documents!.map((x) => x.toJson())),
        "pagination": pagination?.toJson(),
      };
}

class Document {
  int? id;
  String? file;
  DateTime? createdAt;

  Document({
    this.id,
    this.file,
    this.createdAt,
  });

  Document copyWith({
    int? id,
    String? file,
    DateTime? createdAt,
  }) =>
      Document(
        id: id ?? this.id,
        file: file ?? this.file,
        createdAt: createdAt ?? this.createdAt,
      );

  factory Document.fromRawJson(String str) =>
      Document.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Document.fromJson(Map<String, dynamic> json) => Document(
        id: json["id"],
        file: json["file"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "file": file,
        "created_at": createdAt?.toIso8601String(),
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
