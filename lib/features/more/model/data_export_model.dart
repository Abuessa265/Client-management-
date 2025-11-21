import 'dart:convert';

class DataExportModel {
  bool? success;
  String? message;
  String? downloadLink;

  DataExportModel({
    this.success,
    this.message,
    this.downloadLink,
  });

  DataExportModel copyWith({
    bool? success,
    String? message,
    String? downloadLink,
  }) =>
      DataExportModel(
        success: success ?? this.success,
        message: message ?? this.message,
        downloadLink: downloadLink ?? this.downloadLink,
      );

  factory DataExportModel.fromRawJson(String str) =>
      DataExportModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DataExportModel.fromJson(Map<String, dynamic> json) =>
      DataExportModel(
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
