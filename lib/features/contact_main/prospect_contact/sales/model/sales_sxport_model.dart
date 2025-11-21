import 'dart:convert';

class SalesExportModel {
  bool? success;
  String? message;
  String? downloadLink;

  SalesExportModel({
    this.success,
    this.message,
    this.downloadLink,
  });

  SalesExportModel copyWith({
    bool? success,
    String? message,
    String? downloadLink,
  }) =>
      SalesExportModel(
        success: success ?? this.success,
        message: message ?? this.message,
        downloadLink: downloadLink ?? this.downloadLink,
      );

  factory SalesExportModel.fromRawJson(String str) =>
      SalesExportModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SalesExportModel.fromJson(Map<String, dynamic> json) =>
      SalesExportModel(
        success: json["success"],
        message: json["message"],
        downloadLink: json["download_link"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "download_link": downloadLink,
      };
}
