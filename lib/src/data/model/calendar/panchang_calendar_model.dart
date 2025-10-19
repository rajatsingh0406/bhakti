// To parse this JSON data, do
//
//     final panchangCalendarModel = panchangCalendarModelFromJson(jsonString);

import 'dart:convert';

PanchangCalendarModel panchangCalendarModelFromJson(String str) => PanchangCalendarModel.fromJson(json.decode(str));

String panchangCalendarModelToJson(PanchangCalendarModel data) => json.encode(data.toJson());

class PanchangCalendarModel {
    String? status;
    int? code;
    String? message;
    Data? data;

    PanchangCalendarModel({
        this.status,
        this.code,
        this.message,
        this.data,
    });

    factory PanchangCalendarModel.fromJson(Map<String, dynamic> json) => PanchangCalendarModel(
        status: json["status"],
        code: json["code"],
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "code": code,
        "message": message,
        "data": data?.toJson(),
    };
}

class Data {
    String? status;
    int? code;
    String? message;
    List<CalendarData>? data;

    Data({
        this.status,
        this.code,
        this.message,
        this.data,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        status: json["status"],
        code: json["code"],
        message: json["message"],
        data: json["data"] == null ? [] : List<CalendarData>.from(json["data"]!.map((x) => CalendarData.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "code": code,
        "message": message,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    };
}

class CalendarData {
    String? id;
    int? year;
    int? monthNumber;
    Month? month;
    List<Festival>? festivals;
    String? imageUrl;
    bool? active;
    String? accessType;
    String? createdAt;
    String? updatedAt;
    int? v;
    String? calendarImageUrl;

    CalendarData({
        this.id,
        this.year,
        this.monthNumber,
        this.month,
        this.festivals,
        this.imageUrl,
        this.active,
        this.accessType,
        this.createdAt,
        this.updatedAt,
        this.v,
        this.calendarImageUrl,
    });

    factory CalendarData.fromJson(Map<String, dynamic> json) => CalendarData(
        id: json["_id"],
        year: json["year"],
        monthNumber: json["monthNumber"],
        month: json["month"] == null ? null : Month.fromJson(json["month"]),
        festivals: json["festivals"] == null ? [] : List<Festival>.from(json["festivals"]!.map((x) => Festival.fromJson(x))),
        imageUrl: json["imageUrl"],
        active: json["active"],
        accessType: json["accessType"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"],
        calendarImageUrl: json["calendarImageUrl"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "year": year,
        "monthNumber": monthNumber,
        "month": month?.toJson(),
        "festivals": festivals == null ? [] : List<dynamic>.from(festivals!.map((x) => x.toJson())),
        "imageUrl": imageUrl,
        "active": active,
        "accessType": accessType,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
        "calendarImageUrl": calendarImageUrl,
    };
}

class Festival {
    DateTime? date;
    Month? name;
    String? kathaId;
    String? accessType;
    String? id;
    String? createdAt;
    String? updatedAt;

    Festival({
        this.date,
        this.name,
        this.kathaId,
        this.accessType,
        this.id,
        this.createdAt,
        this.updatedAt,
    });

    factory Festival.fromJson(Map<String, dynamic> json) => Festival(
        date: json["date"] == null ? null : DateTime.parse(json["date"]),
        name: json["name"] == null ? null : Month.fromJson(json["name"]),
        kathaId: json["kathaId"],
        accessType: json["accessType"],
        id: json["_id"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
    );

    Map<String, dynamic> toJson() => {
        "date": "${date!.year.toString().padLeft(4, '0')}-${date!.month.toString().padLeft(2, '0')}-${date!.day.toString().padLeft(2, '0')}",
        "name": name?.toJson(),
        "kathaId": kathaId,
        "accessType": accessType,
        "_id": id,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
    };
}

class Month {
    String? hi;
    String? en;

    Month({
        this.hi,
        this.en,
    });

    factory Month.fromJson(Map<String, dynamic> json) => Month(
        hi: json["hi"],
        en: json["en"],
    );

    Map<String, dynamic> toJson() => {
        "hi": hi,
        "en": en,
    };
}
