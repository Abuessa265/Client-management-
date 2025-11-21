import 'dart:convert';

class VoiceNoteDetailsModel {
  bool? status;
  String? message;
  int? code;
  Data? data;

  VoiceNoteDetailsModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  VoiceNoteDetailsModel copyWith({
    bool? status,
    String? message,
    int? code,
    Data? data,
  }) =>
      VoiceNoteDetailsModel(
        status: status ?? this.status,
        message: message ?? this.message,
        code: code ?? this.code,
        data: data ?? this.data,
      );

  factory VoiceNoteDetailsModel.fromRawJson(String str) =>
      VoiceNoteDetailsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory VoiceNoteDetailsModel.fromJson(Map<String, dynamic> json) =>
      VoiceNoteDetailsModel(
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
  String? title;
  String? description;
  dynamic date;
  String? voiceFile;
  int? duration;
  String? status;
  DateTime? createdAt;

  Data({
    this.id,
    this.title,
    this.description,
    this.date,
    this.voiceFile,
    this.duration,
    this.status,
    this.createdAt,
  });

  Data copyWith({
    int? id,
    String? title,
    String? description,
    dynamic date,
    String? voiceFile,
    int? duration,
    String? status,
    DateTime? createdAt,
  }) =>
      Data(
        id: id ?? this.id,
        title: title ?? this.title,
        description: description ?? this.description,
        date: date ?? this.date,
        voiceFile: voiceFile ?? this.voiceFile,
        duration: duration ?? this.duration,
        status: status ?? this.status,
        createdAt: createdAt ?? this.createdAt,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        title: json["title"],
        description: json["description"],
        date: json["date"],
        voiceFile: json["voice_file"],
        duration: json["duration"],
        status: json["status"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "description": description,
        "date": date,
        "voice_file": voiceFile,
        "duration": duration,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
      };
}
