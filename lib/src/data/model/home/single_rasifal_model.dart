// To parse this JSON data, do
//
//     final singleRasifalModel = singleRasifalModelFromJson(jsonString);

import 'dart:convert';

List<SingleRasifalModel> singleRasifalModelFromJson(String str) => List<SingleRasifalModel>.from(json.decode(str).map((x) => SingleRasifalModel.fromJson(x)));

String singleRasifalModelToJson(List<SingleRasifalModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class SingleRasifalModel {
    String? id;
    Rashi? rashi;
    DateTime? date;
    List<Point>? points;
    bool? scheduled;
    String? createdAt;
    String? updatedAt;
    int? v;

    SingleRasifalModel({
        this.id,
        this.rashi,
        this.date,
        this.points,
        this.scheduled,
        this.createdAt,
        this.updatedAt,
        this.v,
    });

    factory SingleRasifalModel.fromJson(Map<String, dynamic> json) => SingleRasifalModel(
        id: json["_id"],
        rashi: json["rashi"] == null ? null : Rashi.fromJson(json["rashi"]),
        date: json["date"] == null ? null : DateTime.parse(json["date"]),
        points: json["points"] == null ? [] : List<Point>.from(json["points"]!.map((x) => Point.fromJson(x))),
        scheduled: json["scheduled"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "rashi": rashi?.toJson(),
        "date": "${date!.year.toString().padLeft(4, '0')}-${date!.month.toString().padLeft(2, '0')}-${date!.day.toString().padLeft(2, '0')}",
        "points": points == null ? [] : List<dynamic>.from(points!.map((x) => x.toJson())),
        "scheduled": scheduled,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
    };
}

class Point {
    List<String>? hi;
    List<String>? en;
    String? id;

    Point({
        this.hi,
        this.en,
        this.id,
    });

    factory Point.fromJson(Map<String, dynamic> json) => Point(
        hi: json["hi"] == null ? [] : List<String>.from(json["hi"]!.map((x) => x)),
        en: json["en"] == null ? [] : List<String>.from(json["en"]!.map((x) => x)),
        id: json["_id"],
    );

    Map<String, dynamic> toJson() => {
        "hi": hi == null ? [] : List<dynamic>.from(hi!.map((x) => x)),
        "en": en == null ? [] : List<dynamic>.from(en!.map((x) => x)),
        "_id": id,
    };
}

class Rashi {
    String? accessType;
    String? id;
    String? key;
    Name? name;
    String? createdAt;
    String? updatedAt;
    int? v;
    String? imageUrl;

    Rashi({
        this.accessType,
        this.id,
        this.key,
        this.name,
        this.createdAt,
        this.updatedAt,
        this.v,
        this.imageUrl,
    });

    factory Rashi.fromJson(Map<String, dynamic> json) => Rashi(
        accessType: json["accessType"],
        id: json["_id"],
        key: json["key"],
        name: json["name"] == null ? null : Name.fromJson(json["name"]),
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"],
        imageUrl: json["imageUrl"],
    );

    Map<String, dynamic> toJson() => {
        "accessType": accessType,
        "_id": id,
        "key": key,
        "name": name?.toJson(),
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
        "imageUrl": imageUrl,
    };
}

class Name {
    String? hi;
    String? en;
    String? id;

    Name({
        this.hi,
        this.en,
        this.id,
    });

    factory Name.fromJson(Map<String, dynamic> json) => Name(
        hi: json["hi"],
        en: json["en"],
        id: json["_id"],
    );

    Map<String, dynamic> toJson() => {
        "hi": hi,
        "en": en,
        "_id": id,
    };
}
