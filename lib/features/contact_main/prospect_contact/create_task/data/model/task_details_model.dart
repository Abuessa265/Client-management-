import 'dart:convert';

class TaskDetailsModel {
  bool? status;
  String? message;
  int? code;
  Data? data;

  TaskDetailsModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  TaskDetailsModel copyWith({
    bool? status,
    String? message,
    int? code,
    Data? data,
  }) =>
      TaskDetailsModel(
        status: status ?? this.status,
        message: message ?? this.message,
        code: code ?? this.code,
        data: data ?? this.data,
      );

  factory TaskDetailsModel.fromRawJson(String str) =>
      TaskDetailsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory TaskDetailsModel.fromJson(Map<String, dynamic> json) =>
      TaskDetailsModel(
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
  DateTime? date;
  dynamic time;
  String? description;
  DateTime? createdAt;

  Data({
    this.id,
    this.name,
    this.date,
    this.time,
    this.description,
    this.createdAt,
  });

  Data copyWith({
    int? id,
    String? name,
    DateTime? date,
    dynamic time,
    String? description,
    DateTime? createdAt,
  }) =>
      Data(
        id: id ?? this.id,
        name: name ?? this.name,
        date: date ?? this.date,
        time: time ?? this.time,
        description: description ?? this.description,
        createdAt: createdAt ?? this.createdAt,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        name: json["name"],
        date: json["date"] == null ? null : DateTime.parse(json["date"]),
        time: json["time"],
        description: json["description"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "date": date?.toIso8601String(),
        "time": time,
        "description": description,
        "created_at": createdAt?.toIso8601String(),
      };
}
