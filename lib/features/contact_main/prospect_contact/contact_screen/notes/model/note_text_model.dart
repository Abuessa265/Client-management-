import 'dart:convert';

class NoteTextModel {
  bool? status;
  String? message;
  int? code;
  Data? data;

  NoteTextModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  NoteTextModel copyWith({
    bool? status,
    String? message,
    int? code,
    Data? data,
  }) =>
      NoteTextModel(
        status: status ?? this.status,
        message: message ?? this.message,
        code: code ?? this.code,
        data: data ?? this.data,
      );

  factory NoteTextModel.fromRawJson(String str) =>
      NoteTextModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory NoteTextModel.fromJson(Map<String, dynamic> json) => NoteTextModel(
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
  String? description;

  Data({
    this.id,
    this.name,
    this.date,
    this.description,
  });

  Data copyWith({
    int? id,
    String? name,
    DateTime? date,
    String? description,
  }) =>
      Data(
        id: id ?? this.id,
        name: name ?? this.name,
        date: date ?? this.date,
        description: description ?? this.description,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        name: json["name"],
        date: json["date"] == null ? null : DateTime.parse(json["date"]),
        description: json["description"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "date": date?.toIso8601String(),
        "description": description,
      };
}
