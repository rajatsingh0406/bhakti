// To parse this JSON data, do
//
//     final singleChalisaModel = singleChalisaModelFromJson(jsonString);

import 'dart:convert';

SingleChalisaModel singleChalisaModelFromJson(String str) => SingleChalisaModel.fromJson(json.decode(str));

String singleChalisaModelToJson(SingleChalisaModel data) => json.encode(data.toJson());

class SingleChalisaModel {
    String? status;
    int? code;
    String? message;
    Data? data;

    SingleChalisaModel({
        this.status,
        this.code,
        this.message,
        this.data,
    });

    factory SingleChalisaModel.fromJson(Map<String, dynamic> json) => SingleChalisaModel(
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
    Name? name;
    String? audioUrl;
    Name? text;
    String? imageUrl;
    String? imagethumb;
    int? position;
    bool? active;
    String? accessType;
    String? createdAt;
    String? updatedAt;
    int? v;

    Data({
        this.id,
        this.name,
        this.audioUrl,
        this.text,
        this.imageUrl,
        this.imagethumb,
        this.position,
        this.active,
        this.accessType,
        this.createdAt,
        this.updatedAt,
        this.v,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["_id"],
        name: json["name"] == null ? null : Name.fromJson(json["name"]),
        audioUrl: json["audioUrl"],
        text: json["text"] == null ? null : Name.fromJson(json["text"]),
        imageUrl: json["imageUrl"],
        imagethumb: json["imagethumb"],
        position: json["position"],
        active: json["active"],
        accessType: json["accessType"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name?.toJson(),
        "audioUrl": audioUrl,
        "text": text?.toJson(),
        "imageUrl": imageUrl,
        "imagethumb": imagethumb,
        "position": position,
        "active": active,
        "accessType": accessType,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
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
