// import 'dart:convert';

// class UpcommigMeetingListModel {
//   bool? status;
//   String? message;
//   int? code;
//   List<Datum>? data;

//   UpcommigMeetingListModel({
//     this.status,
//     this.message,
//     this.code,
//     this.data,
//   });

//   UpcommigMeetingListModel copyWith({
//     bool? status,
//     String? message,
//     int? code,
//     List<Datum>? data,
//   }) =>
//       UpcommigMeetingListModel(
//         status: status ?? this.status,
//         message: message ?? this.message,
//         code: code ?? this.code,
//         data: data ?? this.data,
//       );

//   factory UpcommigMeetingListModel.fromRawJson(String str) =>
//       UpcommigMeetingListModel.fromJson(json.decode(str));

//   String toRawJson() => json.encode(toJson());

//   factory UpcommigMeetingListModel.fromJson(Map<String, dynamic> json) =>
//       UpcommigMeetingListModel(
//         status: json["status"],
//         message: json["message"],
//         code: json["code"],
//         data: json["data"] == null
//             ? []
//             : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
//       );

//   Map<String, dynamic> toJson() => {
//         "status": status,
//         "message": message,
//         "code": code,
//         "data": data == null
//             ? []
//             : List<dynamic>.from(data!.map((x) => x.toJson())),
//       };
// }

// class Datum {
//   int? id;
//   String? name;
//   String? description;
//   String? location;
//   DateTime? date;
//   String? time;
//   bool? reminder;
//   int? reminderTime;

//   Datum({
//     this.id,
//     this.name,
//     this.description,
//     this.location,
//     this.date,
//     this.time,
//     this.reminder,
//     this.reminderTime,
//   });

//   Datum copyWith({
//     int? id,
//     String? name,
//     String? description,
//     String? location,
//     DateTime? date,
//     String? time,
//     bool? reminder,
//     int? reminderTime,
//   }) =>
//       Datum(
//         id: id ?? this.id,
//         name: name ?? this.name,
//         description: description ?? this.description,
//         location: location ?? this.location,
//         date: date ?? this.date,
//         time: time ?? this.time,
//         reminder: reminder ?? this.reminder,
//         reminderTime: reminderTime ?? this.reminderTime,
//       );

//   factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

//   String toRawJson() => json.encode(toJson());

//   factory Datum.fromJson(Map<String, dynamic> json) => Datum(
//         id: json["id"],
//         name: json["name"],
//         description: json["description"],
//         location: json["location"],
//         date: json["date"] == null ? null : DateTime.parse(json["date"]),
//         time: json["time"],
//         reminder: json["reminder"],
//         reminderTime: json["reminder_time"],
//       );

//   Map<String, dynamic> toJson() => {
//         "id": id,
//         "name": name,
//         "description": description,
//         "location": location,
//         "date": date?.toIso8601String(),
//         "time": time,
//         "reminder": reminder,
//         "reminder_time": reminderTime,
//       };
// }

import 'dart:convert';

class UpcommigMeetingListModel {
  bool? status;
  String? message;
  int? code;
  List<Datum>? data;

  UpcommigMeetingListModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  UpcommigMeetingListModel copyWith({
    bool? status,
    String? message,
    int? code,
    List<Datum>? data,
  }) =>
      UpcommigMeetingListModel(
        status: status ?? this.status,
        message: message ?? this.message,
        code: code ?? this.code,
        data: data ?? this.data,
      );

  factory UpcommigMeetingListModel.fromRawJson(String str) =>
      UpcommigMeetingListModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UpcommigMeetingListModel.fromJson(Map<String, dynamic> json) =>
      UpcommigMeetingListModel(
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
  String? description;
  String? location;
  DateTime? date;
  String? time;
  bool? reminder;
  int? reminderTime;
  String? type;
  int? customerId;

  Datum({
    this.id,
    this.name,
    this.description,
    this.location,
    this.date,
    this.time,
    this.reminder,
    this.reminderTime,
    this.type,
    this.customerId,
  });

  Datum copyWith({
    int? id,
    String? name,
    String? description,
    String? location,
    DateTime? date,
    String? time,
    bool? reminder,
    int? reminderTime,
    String? type,
    int? customerId,
  }) =>
      Datum(
        id: id ?? this.id,
        name: name ?? this.name,
        description: description ?? this.description,
        location: location ?? this.location,
        date: date ?? this.date,
        time: time ?? this.time,
        reminder: reminder ?? this.reminder,
        reminderTime: reminderTime ?? this.reminderTime,
        type: type ?? this.type,
        customerId: customerId ?? this.customerId,
      );

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        name: json["name"],
        description: json["description"],
        location: json["location"],
        date: json["date"] == null ? null : DateTime.parse(json["date"]),
        time: json["time"],
        reminder: json["reminder"],
        reminderTime: json["reminder_time"],
        type: json["type"],
        customerId: json["customer_id"],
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
        "type": type,
        "customer_id": customerId,
      };
}
