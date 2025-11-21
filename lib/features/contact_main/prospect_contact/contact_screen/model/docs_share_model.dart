import 'dart:convert';

class DocsShareModel {
  bool? status;
  String? message;
  int? code;
  Data? data;

  DocsShareModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  DocsShareModel copyWith({
    bool? status,
    String? message,
    int? code,
    Data? data,
  }) =>
      DocsShareModel(
        status: status ?? this.status,
        message: message ?? this.message,
        code: code ?? this.code,
        data: data ?? this.data,
      );

  factory DocsShareModel.fromRawJson(String str) =>
      DocsShareModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DocsShareModel.fromJson(Map<String, dynamic> json) => DocsShareModel(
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
  int? id;
  String? file;

  Data({
    this.id,
    this.file,
  });

  Data copyWith({
    int? id,
    String? file,
  }) =>
      Data(
        id: id ?? this.id,
        file: file ?? this.file,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        file: json["file"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "file": file,
      };
}
