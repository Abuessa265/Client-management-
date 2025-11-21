import 'dart:convert';

class TaskListModel {
  bool? status;
  String? message;
  int? code;
  Data? data;

  TaskListModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  TaskListModel copyWith({
    bool? status,
    String? message,
    int? code,
    Data? data,
  }) =>
      TaskListModel(
        status: status ?? this.status,
        message: message ?? this.message,
        code: code ?? this.code,
        data: data ?? this.data,
      );

  factory TaskListModel.fromRawJson(String str) =>
      TaskListModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory TaskListModel.fromJson(Map<String, dynamic> json) => TaskListModel(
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
  List<Task>? tasks;
  Pagination? pagination;

  Data({
    this.tasks,
    this.pagination,
  });

  Data copyWith({
    List<Task>? tasks,
    Pagination? pagination,
  }) =>
      Data(
        tasks: tasks ?? this.tasks,
        pagination: pagination ?? this.pagination,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        tasks: json["tasks"] == null
            ? []
            : List<Task>.from(json["tasks"]!.map((x) => Task.fromJson(x))),
        pagination: json["pagination"] == null
            ? null
            : Pagination.fromJson(json["pagination"]),
      );

  Map<String, dynamic> toJson() => {
        "tasks": tasks == null
            ? []
            : List<dynamic>.from(tasks!.map((x) => x.toJson())),
        "pagination": pagination?.toJson(),
      };
}

class Pagination {
  int? currentPage;
  int? lastPage;
  int? total;

  Pagination({
    this.currentPage,
    this.lastPage,
    this.total,
  });

  Pagination copyWith({
    int? currentPage,
    int? lastPage,
    int? total,
  }) =>
      Pagination(
        currentPage: currentPage ?? this.currentPage,
        lastPage: lastPage ?? this.lastPage,
        total: total ?? this.total,
      );

  factory Pagination.fromRawJson(String str) =>
      Pagination.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Pagination.fromJson(Map<String, dynamic> json) => Pagination(
        currentPage: json["current_page"],
        lastPage: json["last_page"],
        total: json["total"],
      );

  Map<String, dynamic> toJson() => {
        "current_page": currentPage,
        "last_page": lastPage,
        "total": total,
      };
}

class Task {
  int? id;
  String? name;
  DateTime? date;
  String? time;
  String? description;
  DateTime? createdAt;

  Task({
    this.id,
    this.name,
    this.date,
    this.time,
    this.description,
    this.createdAt,
  });

  Task copyWith({
    int? id,
    String? name,
    DateTime? date,
    String? time,
    String? description,
    DateTime? createdAt,
  }) =>
      Task(
        id: id ?? this.id,
        name: name ?? this.name,
        date: date ?? this.date,
        time: time ?? this.time,
        description: description ?? this.description,
        createdAt: createdAt ?? this.createdAt,
      );

  factory Task.fromRawJson(String str) => Task.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Task.fromJson(Map<String, dynamic> json) => Task(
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
