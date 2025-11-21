import 'dart:convert';

class ProfileDataModel {
  bool? status;
  String? message;
  int? code;
  Data? data;

  ProfileDataModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  ProfileDataModel copyWith({
    bool? status,
    String? message,
    int? code,
    Data? data,
  }) =>
      ProfileDataModel(
        status: status ?? this.status,
        message: message ?? this.message,
        code: code ?? this.code,
        data: data ?? this.data,
      );

  factory ProfileDataModel.fromRawJson(String str) =>
      ProfileDataModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProfileDataModel.fromJson(Map<String, dynamic> json) =>
      ProfileDataModel(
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
  String? name;
  String? email;
  String? role;
  DateTime? emailVerifiedAt;
  dynamic otp;
  int? isOtpVerified;
  dynamic otpExpiresAt;
  dynamic otpVerifiedAt;
  bool? termsAndConditions;
  dynamic language;
  String? avatar;
  dynamic coverPhoto;
  dynamic address;
  dynamic googleId;
  dynamic facebookId;
  dynamic appleId;
  String? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  dynamic deletedAt;

  Data({
    this.id,
    this.name,
    this.email,
    this.role,
    this.emailVerifiedAt,
    this.otp,
    this.isOtpVerified,
    this.otpExpiresAt,
    this.otpVerifiedAt,
    this.termsAndConditions,
    this.language,
    this.avatar,
    this.coverPhoto,
    this.address,
    this.googleId,
    this.facebookId,
    this.appleId,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  Data copyWith({
    int? id,
    String? name,
    String? email,
    String? role,
    DateTime? emailVerifiedAt,
    dynamic otp,
    int? isOtpVerified,
    dynamic otpExpiresAt,
    dynamic otpVerifiedAt,
    bool? termsAndConditions,
    dynamic language,
    String? avatar,
    dynamic coverPhoto,
    dynamic address,
    dynamic googleId,
    dynamic facebookId,
    dynamic appleId,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    dynamic deletedAt,
  }) =>
      Data(
        id: id ?? this.id,
        name: name ?? this.name,
        email: email ?? this.email,
        role: role ?? this.role,
        emailVerifiedAt: emailVerifiedAt ?? this.emailVerifiedAt,
        otp: otp ?? this.otp,
        isOtpVerified: isOtpVerified ?? this.isOtpVerified,
        otpExpiresAt: otpExpiresAt ?? this.otpExpiresAt,
        otpVerifiedAt: otpVerifiedAt ?? this.otpVerifiedAt,
        termsAndConditions: termsAndConditions ?? this.termsAndConditions,
        language: language ?? this.language,
        avatar: avatar ?? this.avatar,
        coverPhoto: coverPhoto ?? this.coverPhoto,
        address: address ?? this.address,
        googleId: googleId ?? this.googleId,
        facebookId: facebookId ?? this.facebookId,
        appleId: appleId ?? this.appleId,
        status: status ?? this.status,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt ?? this.deletedAt,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        name: json["name"],
        email: json["email"],
        role: json["role"],
        emailVerifiedAt: json["email_verified_at"] == null
            ? null
            : DateTime.parse(json["email_verified_at"]),
        otp: json["otp"],
        isOtpVerified: json["is_otp_verified"],
        otpExpiresAt: json["otp_expires_at"],
        otpVerifiedAt: json["otp_verified_at"],
        termsAndConditions: json["terms_and_conditions"],
        language: json["language"],
        avatar: json["avatar"],
        coverPhoto: json["cover_photo"],
        address: json["address"],
        googleId: json["google_id"],
        facebookId: json["facebook_id"],
        appleId: json["apple_id"],
        status: json["status"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        deletedAt: json["deleted_at"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "email": email,
        "role": role,
        "email_verified_at": emailVerifiedAt?.toIso8601String(),
        "otp": otp,
        "is_otp_verified": isOtpVerified,
        "otp_expires_at": otpExpiresAt,
        "otp_verified_at": otpVerifiedAt,
        "terms_and_conditions": termsAndConditions,
        "language": language,
        "avatar": avatar,
        "cover_photo": coverPhoto,
        "address": address,
        "google_id": googleId,
        "facebook_id": facebookId,
        "apple_id": appleId,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "deleted_at": deletedAt,
      };
}
