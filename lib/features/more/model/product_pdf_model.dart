import 'dart:convert';

class PdfGenerationResponseModel {
  final bool? success;
  final String? message;
  final String? downloadUrl;

  PdfGenerationResponseModel({
    this.success,
    this.message,
    this.downloadUrl,
  });

  // CopyWith method
  PdfGenerationResponseModel copyWith({
    bool? success,
    String? message,
    String? downloadUrl,
  }) {
    return PdfGenerationResponseModel(
      success: success ?? this.success,
      message: message ?? this.message,
      downloadUrl: downloadUrl ?? this.downloadUrl,
    );
  }

  // From JSON
  factory PdfGenerationResponseModel.fromJson(Map<String, dynamic> json) {
    return PdfGenerationResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      downloadUrl: json['download_url'] as String?,
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'download_url': downloadUrl,
    };
  }

  @override
  String toString() {
    return 'PdfGenerationResponseModel{success: $success, message: $message, downloadUrl: $downloadUrl}';
  }

  // Additional helper methods if you need to work with JSON strings directly
  static PdfGenerationResponseModel? fromJsonString(String jsonString) {
    try {
      final decoded = json.decode(jsonString) as Map<String, dynamic>;
      return PdfGenerationResponseModel.fromJson(decoded);
    } catch (e) {
      return null;
    }
  }

  String toJsonString() {
    return json.encode(toJson());
  }
}