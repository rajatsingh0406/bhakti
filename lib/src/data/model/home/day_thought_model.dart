// To parse this JSON data, do
//
//     final dayThoughtModel = dayThoughtModelFromJson(jsonString);

import 'dart:convert';

DayThoughtModel dayThoughtModelFromJson(String str) => DayThoughtModel.fromJson(json.decode(str));

String dayThoughtModelToJson(DayThoughtModel data) => json.encode(data.toJson());

class DayThoughtModel {
    String? status;
    int? code;
    String? message;
    Data? data;

    DayThoughtModel({
        this.status,
        this.code,
        this.message,
        this.data,
    });

    factory DayThoughtModel.fromJson(Map<String, dynamic> json) => DayThoughtModel(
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
    String? id;
    Author? thought;
    Author? author;
    DateTime? date;
    int? position;
    bool? active;
    String? accessType;
    String? createdAt;
    String? updatedAt;
    int? v;

    Data({
        this.id,
        this.thought,
        this.author,
        this.date,
        this.position,
        this.active,
        this.accessType,
        this.createdAt,
        this.updatedAt,
        this.v,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["_id"],
        thought: json["thought"] == null ? null : Author.fromJson(json["thought"]),
        author: json["author"] == null ? null : Author.fromJson(json["author"]),
        date: json["date"] == null ? null : DateTime.parse(json["date"]),
        position: json["position"],
        active: json["active"],
        accessType: json["accessType"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "thought": thought?.toJson(),
        "author": author?.toJson(),
        "date": "${date!.year.toString().padLeft(4, '0')}-${date!.month.toString().padLeft(2, '0')}-${date!.day.toString().padLeft(2, '0')}",
        "position": position,
        "active": active,
        "accessType": accessType,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
    };
}

class Author {
    String? hi;
    String? id;

    Author({
        this.hi,
        this.id,
    });

    factory Author.fromJson(Map<String, dynamic> json) => Author(
        hi: json["hi"],
        id: json["_id"],
    );

    Map<String, dynamic> toJson() => {
        "hi": hi,
        "_id": id,
    };
}
