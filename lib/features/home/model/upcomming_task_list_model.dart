// import 'dart:convert';

// class UpcommigTaskListModel {
//   bool? status;
//   String? message;
//   int? code;
//   List<Datum>? data;

//   UpcommigTaskListModel({
//     this.status,
//     this.message,
//     this.code,
//     this.data,
//   });

//   UpcommigTaskListModel copyWith({
//     bool? status,
//     String? message,
//     int? code,
//     List<Datum>? data,
//   }) =>
//       UpcommigTaskListModel(
//         status: status ?? this.status,
//         message: message ?? this.message,
//         code: code ?? this.code,
//         data: data ?? this.data,
//       );

//   factory UpcommigTaskListModel.fromRawJson(String str) =>
//       UpcommigTaskListModel.fromJson(json.decode(str));

//   String toRawJson() => json.encode(toJson());

//   factory UpcommigTaskListModel.fromJson(Map<String, dynamic> json) =>
//       UpcommigTaskListModel(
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
//   DateTime? date;
//   String? time;
//   String? description;
//   DateTime? createdAt;

//   Datum({
//     this.id,
//     this.name,
//     this.date,
//     this.time,
//     this.description,
//     this.createdAt,
//   });

//   Datum copyWith({
//     int? id,
//     String? name,
//     DateTime? date,
//     String? time,
//     String? description,
//     DateTime? createdAt,
//   }) =>
//       Datum(
//         id: id ?? this.id,
//         name: name ?? this.name,
//         date: date ?? this.date,
//         time: time ?? this.time,
//         description: description ?? this.description,
//         createdAt: createdAt ?? this.createdAt,
//       );

//   factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

//   String toRawJson() => json.encode(toJson());

//   factory Datum.fromJson(Map<String, dynamic> json) => Datum(
//         id: json["id"],
//         name: json["name"],
//         date: json["date"] == null ? null : DateTime.parse(json["date"]),
//         time: json["time"],
//         description: json["description"],
//         createdAt: json["created_at"] == null
//             ? null
//             : DateTime.parse(json["created_at"]),
//       );

//   Map<String, dynamic> toJson() => {
//         "id": id,
//         "name": name,
//         "date": date?.toIso8601String(),
//         "time": time,
//         "description": description,
//         "created_at": createdAt?.toIso8601String(),
//       };
// }

import 'dart:convert';

class UpcommigTaskListModel {
  bool? status;
  String? message;
  int? code;
  List<Datum>? data;

  UpcommigTaskListModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  UpcommigTaskListModel copyWith({
    bool? status,
    String? message,
    int? code,
    List<Datum>? data,
  }) =>
      UpcommigTaskListModel(
        status: status ?? this.status,
        message: message ?? this.message,
        code: code ?? this.code,
        data: data ?? this.data,
      );

  factory UpcommigTaskListModel.fromRawJson(String str) =>
      UpcommigTaskListModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UpcommigTaskListModel.fromJson(Map<String, dynamic> json) =>
      UpcommigTaskListModel(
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
  int? customerId;

  Datum({
    this.id,
    this.name,
    this.date,
    this.time,
    this.description,
    this.createdAt,
    this.type,
    this.customerId,
  });

  Datum copyWith({
    int? id,
    String? name,
    DateTime? date,
    String? time,
    String? description,
    DateTime? createdAt,
    String? type,
    int? customerId,
  }) =>
      Datum(
        id: id ?? this.id,
        name: name ?? this.name,
        date: date ?? this.date,
        time: time ?? this.time,
        description: description ?? this.description,
        createdAt: createdAt ?? this.createdAt,
        type: type ?? this.type,
        customerId: customerId ?? this.customerId,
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
        customerId: json["customer_id"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "date": date?.toIso8601String(),
        "time": time,
        "description": description,
        "created_at": createdAt?.toIso8601String(),
        "type": type,
        "customer_id": customerId,
      };
}
