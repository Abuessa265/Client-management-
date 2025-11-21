import 'dart:convert';

class CustomerActivityModel {
  bool? status;
  String? message;
  int? code;
  List<Datum>? data;

  CustomerActivityModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  CustomerActivityModel copyWith({
    bool? status,
    String? message,
    int? code,
    List<Datum>? data,
  }) =>
      CustomerActivityModel(
        status: status ?? this.status,
        message: message ?? this.message,
        code: code ?? this.code,
        data: data ?? this.data,
      );

  factory CustomerActivityModel.fromRawJson(String str) =>
      CustomerActivityModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CustomerActivityModel.fromJson(Map<String, dynamic> json) =>
      CustomerActivityModel(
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
  String? time;
  String? description;
  DateTime? createdAt;
  String? type;
  String? location;
  bool? reminder;
  int? reminderTime;
  String? status;
  String? title;
  String? voiceFile;
  int? duration;

  Datum({
    this.id,
    this.name,
    this.date,
    this.time,
    this.description,
    this.createdAt,
    this.type,
    this.location,
    this.reminder,
    this.reminderTime,
    this.status,
    this.title,
    this.voiceFile,
    this.duration,
  });

  Datum copyWith({
    int? id,
    String? name,
    DateTime? date,
    String? time,
    String? description,
    DateTime? createdAt,
    String? type,
    String? location,
    bool? reminder,
    int? reminderTime,
    String? status,
    String? title,
    String? voiceFile,
    int? duration,
  }) =>
      Datum(
        id: id ?? this.id,
        name: name ?? this.name,
        date: date ?? this.date,
        time: time ?? this.time,
        description: description ?? this.description,
        createdAt: createdAt ?? this.createdAt,
        type: type ?? this.type,
        location: location ?? this.location,
        reminder: reminder ?? this.reminder,
        reminderTime: reminderTime ?? this.reminderTime,
        status: status ?? this.status,
        title: title ?? this.title,
        voiceFile: voiceFile ?? this.voiceFile,
        duration: duration ?? this.duration,
      );

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        name: json["name"],
        date: json["date"] == null ? null : DateTime.parse(json["date"]),
        time: json["time"],
        description: json["description"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        type: json["type"],
        location: json["location"],
        reminder: json["reminder"],
        reminderTime: json["reminder_time"],
        status: json["status"],
        title: json["title"],
        voiceFile: json["voice_file"],
        duration: json["duration"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "date": date?.toIso8601String(),
        "time": time,
        "description": description,
        "created_at": createdAt?.toIso8601String(),
        "type": type,
        "location": location,
        "reminder": reminder,
        "reminder_time": reminderTime,
        "status": status,
        "title": title,
        "voice_file": voiceFile,
        "duration": duration,
      };
}
