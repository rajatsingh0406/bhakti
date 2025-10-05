// To parse this JSON data, do
//
//     final chalisaModel = chalisaModelFromJson(jsonString);

import 'dart:convert';

ChalisaModel chalisaModelFromJson(String str) => ChalisaModel.fromJson(json.decode(str));

String chalisaModelToJson(ChalisaModel data) => json.encode(data.toJson());

class ChalisaModel {
    String? status;
    int? code;
    String? message;
    List<ChalisaData>? data;

    ChalisaModel({
        this.status,
        this.code,
        this.message,
        this.data,
    });

    factory ChalisaModel.fromJson(Map<String, dynamic> json) => ChalisaModel(
        status: json["status"],
        code: json["code"],
        message: json["message"],
        data: json["data"] == null ? [] : List<ChalisaData>.from(json["data"]!.map((x) => ChalisaData.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "code": code,
        "message": message,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    };
}

class ChalisaData {
    String? id;
    Name? name;
    String? audioUrl;
    Name? text;
    String? imageUrl;
    int? position;
    bool? active;
    String? createdAt;
    String? updatedAt;
    int? v;
    String? accessType;
    String? imagethumb;

    ChalisaData({
        this.id,
        this.name,
        this.audioUrl,
        this.text,
        this.imageUrl,
        this.position,
        this.active,
        this.createdAt,
        this.updatedAt,
        this.v,
        this.accessType,
        this.imagethumb,
    });

    factory ChalisaData.fromJson(Map<String, dynamic> json) => ChalisaData(
        id: json["_id"],
        name: json["name"] == null ? null : Name.fromJson(json["name"]),
        audioUrl: json["audioUrl"],
        text: json["text"] == null ? null : Name.fromJson(json["text"]),
        imageUrl: json["imageUrl"],
        position: json["position"],
        active: json["active"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"],
        accessType: json["accessType"],
        imagethumb: json["imagethumb"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name?.toJson(),
        "audioUrl": audioUrl,
        "text": text?.toJson(),
        "imageUrl": imageUrl,
        "position": position,
        "active": active,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
        "accessType": accessType,
        "imagethumb": imagethumb,
    };
}

class Name {
    String? hi;
    String? en;

    Name({
        this.hi,
        this.en,
    });

    factory Name.fromJson(Map<String, dynamic> json) => Name(
        hi: json["hi"],
        en: json["en"],
    );

    Map<String, dynamic> toJson() => {
        "hi": hi,
        "en": en,
    };
}
