import 'dart:convert';
import 'dart:io';

class NotesListModel {
  bool? status;
  String? message;
  int? code;
  List<Datum>? data;

  NotesListModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  NotesListModel copyWith({
    bool? status,
    String? message,
    int? code,
    List<Datum>? data,
  }) =>
      NotesListModel(
        status: status ?? this.status,
        message: message ?? this.message,
        code: code ?? this.code,
        data: data ?? this.data,
      );

  factory NotesListModel.fromRawJson(String str) =>
      NotesListModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory NotesListModel.fromJson(Map<String, dynamic> json) => NotesListModel(
        status: json["status"],
        message: json["message"],
        code: json["code"],
        data: json["data"] == null
            ? []
            : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "code": code,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class Datum {
  int? id;
  String? name;
  DateTime? date;
  String? description;
  String? type;
  String? title;
  File? voiceFile;
  int? duration;
  String? status;
  DateTime? createdAt;

  Datum({
    this.id,
    this.name,
    this.date,
    this.description,
    this.type,
    this.title,
    this.voiceFile,
    this.duration,
    this.status,
    this.createdAt,
  });

  Datum copyWith({
    int? id,
    String? name,
    DateTime? date,
    String? description,
    String? type,
    String? title,
    File? voiceFile, // ✅ fixed type here
    int? duration,
    String? status,
    DateTime? createdAt,
  }) =>
      Datum(
        id: id ?? this.id,
        name: name ?? this.name,
        date: date ?? this.date,
        description: description ?? this.description,
        type: type ?? this.type,
        title: title ?? this.title,
        voiceFile: voiceFile ?? this.voiceFile, // ✅ uses File type
        duration: duration ?? this.duration,
        status: status ?? this.status,
        createdAt: createdAt ?? this.createdAt,
      );

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        name: json["name"],
        date: json["date"] == null ? null : DateTime.parse(json["date"]),
        description: json["description"],
        type: json["type"],
        title: json["title"],
        voiceFile: json["voice_file"] != null
            ? File(json["voice_file"])
            : null, // ✅ fixed here
        duration: json["duration"],
        status: json["status"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "date": date?.toIso8601String(),
        "description": description,
        "type": type,
        "title": title,
        "voice_file": voiceFile?.path, // ✅ convert File to path string
        "duration": duration,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
      };
}
