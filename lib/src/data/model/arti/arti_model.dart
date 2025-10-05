// To parse this JSON data, do
//
//     final artiModel = artiModelFromJson(jsonString);

import 'dart:convert';

ArtiModel artiModelFromJson(String str) => ArtiModel.fromJson(json.decode(str));

String artiModelToJson(ArtiModel data) => json.encode(data.toJson());

class ArtiModel {
    String? status;
    int? code;
    String? message;
    List<Datum>? data;

    ArtiModel({
        this.status,
        this.code,
        this.message,
        this.data,
    });

    factory ArtiModel.fromJson(Map<String, dynamic> json) => ArtiModel(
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
    String? id;
    Description? name;
    Description? description;
    String? audioUrl;
    int? position;
    bool? active;
    String? createdAt;
    String? updatedAt;
    int? v;
    String? accessType;
    String? imageUrl;
    String? imagethumb;

    Datum({
        this.id,
        this.name,
        this.description,
        this.audioUrl,
        this.position,
        this.active,
        this.createdAt,
        this.updatedAt,
        this.v,
        this.accessType,
        this.imageUrl,
        this.imagethumb,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["_id"],
        name: json["name"] == null ? null : Description.fromJson(json["name"]),
        description: json["description"] == null ? null : Description.fromJson(json["description"]),
        audioUrl: json["audioUrl"],
        position: json["position"],
        active: json["active"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"],
        accessType: json["accessType"],
        imageUrl: json["imageUrl"],
        imagethumb: json["imagethumb"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name?.toJson(),
        "description": description?.toJson(),
        "audioUrl": audioUrl,
        "position": position,
        "active": active,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
        "accessType": accessType,
        "imageUrl": imageUrl,
        "imagethumb": imagethumb,
    };
}

class Description {
    String? hi;
    String? en;

    Description({
        this.hi,
        this.en,
    });

    factory Description.fromJson(Map<String, dynamic> json) => Description(
        hi: json["hi"],
        en: json["en"],
    );

    Map<String, dynamic> toJson() => {
        "hi": hi,
        "en": en,
    };
}
