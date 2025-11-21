import 'dart:convert';

class MeetingDetailsModel {
  bool? status;
  String? message;
  int? code;
  Data? data;

  MeetingDetailsModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  MeetingDetailsModel copyWith({
    bool? status,
    String? message,
    int? code,
    Data? data,
  }) =>
      MeetingDetailsModel(
        status: status ?? this.status,
        message: message ?? this.message,
        code: code ?? this.code,
        data: data ?? this.data,
      );

  factory MeetingDetailsModel.fromRawJson(String str) =>
      MeetingDetailsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MeetingDetailsModel.fromJson(Map<String, dynamic> json) =>
      MeetingDetailsModel(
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
  String? description;
  String? location;
  DateTime? date;
  String? time;
  bool? reminder;
  int? reminderTime;

  Data({
    this.id,
    this.name,
    this.description,
    this.location,
    this.date,
    this.time,
    this.reminder,
    this.reminderTime,
  });

  Data copyWith({
    int? id,
    String? name,
    String? description,
    String? location,
    DateTime? date,
    String? time,
    bool? reminder,
    int? reminderTime,
  }) =>
      Data(
        id: id ?? this.id,
        name: name ?? this.name,
        description: description ?? this.description,
        location: location ?? this.location,
        date: date ?? this.date,
        time: time ?? this.time,
        reminder: reminder ?? this.reminder,
        reminderTime: reminderTime ?? this.reminderTime,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        name: json["name"],
        description: json["description"],
        location: json["location"],
        date: json["date"] == null ? null : DateTime.parse(json["date"]),
        time: json["time"],
        reminder: json["reminder"],
        reminderTime: json["reminder_time"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "description": description,
        "location": location,
        "date": date?.toIso8601String(),
        "time": time,
        "reminder": reminder,
        "reminder_time": reminderTime,
      };
}
