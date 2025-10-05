// To parse this JSON data, do
//
//     final rashifalModel = rashifalModelFromJson(jsonString);

import 'dart:convert';

RashifalModel rashifalModelFromJson(String str) => RashifalModel.fromJson(json.decode(str));

String rashifalModelToJson(RashifalModel data) => json.encode(data.toJson());

class RashifalModel {
    String? status;
    int? code;
    String? message;
    List<Datum>? data;

    RashifalModel({
        this.status,
        this.code,
        this.message,
        this.data,
    });

    factory RashifalModel.fromJson(Map<String, dynamic> json) => RashifalModel(
        status: json["status"],
        code: json["code"],
        message: json["message"],
        data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "code": code,
        "message": message,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    };
}

class Datum {
    String? accessType;
    String? id;
    String? key;
    Name? name;
    String? createdAt;
    String? updatedAt;
    int? v;
    String? imageUrl;

    Datum({
        this.accessType,
        this.id,
        this.key,
        this.name,
        this.createdAt,
        this.updatedAt,
        this.v,
        this.imageUrl,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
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
