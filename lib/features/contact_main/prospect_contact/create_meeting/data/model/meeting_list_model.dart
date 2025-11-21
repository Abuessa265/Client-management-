import 'dart:convert';

class MeetingListModel {
  bool? status;
  String? message;
  int? code;
  Data? data;

  MeetingListModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  MeetingListModel copyWith({
    bool? status,
    String? message,
    int? code,
    Data? data,
  }) =>
      MeetingListModel(
        status: status ?? this.status,
        message: message ?? this.message,
        code: code ?? this.code,
        data: data ?? this.data,
      );

  factory MeetingListModel.fromRawJson(String str) =>
      MeetingListModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MeetingListModel.fromJson(Map<String, dynamic> json) =>
      MeetingListModel(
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
  List<Meeting>? meetings;
  Pagination? pagination;

  Data({
    this.meetings,
    this.pagination,
  });

  Data copyWith({
    List<Meeting>? meetings,
    Pagination? pagination,
  }) =>
      Data(
        meetings: meetings ?? this.meetings,
        pagination: pagination ?? this.pagination,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        meetings: json["meetings"] == null
            ? []
            : List<Meeting>.from(
                json["meetings"]!.map((x) => Meeting.fromJson(x))),
        pagination: json["pagination"] == null
            ? null
            : Pagination.fromJson(json["pagination"]),
      );

  Map<String, dynamic> toJson() => {
        "meetings": meetings == null
            ? []
            : List<dynamic>.from(meetings!.map((x) => x.toJson())),
        "pagination": pagination?.toJson(),
      };
}

class Meeting {
  int? id;
  String? name;
  String? description;
  String? location;
  DateTime? date;
  String? time;
  bool? reminder;
  int? reminderTime;

  Meeting({
    this.id,
    this.name,
    this.description,
    this.location,
    this.date,
    this.time,
    this.reminder,
    this.reminderTime,
  });

  Meeting copyWith({
    int? id,
    String? name,
    String? description,
    String? location,
    DateTime? date,
    String? time,
    bool? reminder,
    int? reminderTime,
  }) =>
      Meeting(
        id: id ?? this.id,
        name: name ?? this.name,
        description: description ?? this.description,
        location: location ?? this.location,
        date: date ?? this.date,
        time: time ?? this.time,
        reminder: reminder ?? this.reminder,
        reminderTime: reminderTime ?? this.reminderTime,
      );

  factory Meeting.fromRawJson(String str) => Meeting.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Meeting.fromJson(Map<String, dynamic> json) => Meeting(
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
