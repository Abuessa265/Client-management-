// import 'dart:convert';

// class UpcommigTastingListModel {
//   bool? status;
//   String? message;
//   int? code;
//   List<Datum>? data;

//   UpcommigTastingListModel({
//     this.status,
//     this.message,
//     this.code,
//     this.data,
//   });

//   UpcommigTastingListModel copyWith({
//     bool? status,
//     String? message,
//     int? code,
//     List<Datum>? data,
//   }) =>
//       UpcommigTastingListModel(
//         status: status ?? this.status,
//         message: message ?? this.message,
//         code: code ?? this.code,
//         data: data ?? this.data,
//       );

//   factory UpcommigTastingListModel.fromRawJson(String str) =>
//       UpcommigTastingListModel.fromJson(json.decode(str));

//   String toRawJson() => json.encode(toJson());

//   factory UpcommigTastingListModel.fromJson(Map<String, dynamic> json) =>
//       UpcommigTastingListModel(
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
//   String? type;
//   String? status;
//   DateTime? createdAt;

//   Datum({
//     this.id,
//     this.name,
//     this.date,
//     this.time,
//     this.description,
//     this.type,
//     this.status,
//     this.createdAt,
//   });

//   Datum copyWith({
//     int? id,
//     String? name,
//     DateTime? date,
//     String? time,
//     String? description,
//     String? type,
//     String? status,
//     DateTime? createdAt,
//   }) =>
//       Datum(
//         id: id ?? this.id,
//         name: name ?? this.name,
//         date: date ?? this.date,
//         time: time ?? this.time,
//         description: description ?? this.description,
//         type: type ?? this.type,
//         status: status ?? this.status,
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
//         type: json["type"],
//         status: json["status"],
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
//         "type": type,
//         "status": status,
//         "created_at": createdAt?.toIso8601String(),
//       };
// }

import 'dart:convert';

class UpcommigTastingListModel {
  bool? status;
  String? message;
  int? code;
  List<Datum>? data;

  UpcommigTastingListModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  UpcommigTastingListModel copyWith({
    bool? status,
    String? message,
    int? code,
    List<Datum>? data,
  }) =>
      UpcommigTastingListModel(
        status: status ?? this.status,
        message: message ?? this.message,
        code: code ?? this.code,
        data: data ?? this.data,
      );

  factory UpcommigTastingListModel.fromRawJson(String str) =>
      UpcommigTastingListModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UpcommigTastingListModel.fromJson(Map<String, dynamic> json) =>
      UpcommigTastingListModel(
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
  String? type;
  String? status;
  DateTime? createdAt;
  int? customerId;

  Datum({
    this.id,
    this.name,
    this.date,
    this.time,
    this.description,
    this.type,
    this.status,
    this.createdAt,
    this.customerId,
  });

  Datum copyWith({
    int? id,
    String? name,
    DateTime? date,
    String? time,
    String? description,
    String? type,
    String? status,
    DateTime? createdAt,
    int? customerId,
  }) =>
      Datum(
        id: id ?? this.id,
        name: name ?? this.name,
        date: date ?? this.date,
        time: time ?? this.time,
        description: description ?? this.description,
        type: type ?? this.type,
        status: status ?? this.status,
        createdAt: createdAt ?? this.createdAt,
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
        type: json["type"],
        status: json["status"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        customerId: json["customer_id"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "date": date?.toIso8601String(),
        "time": time,
        "description": description,
        "type": type,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "customer_id": customerId,
      };
}
