// To parse this JSON data, do
//
//     final singleMantraModel = singleMantraModelFromJson(jsonString);

import 'dart:convert';

SingleMantraModel singleMantraModelFromJson(String str) => SingleMantraModel.fromJson(json.decode(str));

String singleMantraModelToJson(SingleMantraModel data) => json.encode(data.toJson());

class SingleMantraModel {
    String? status;
    int? code;
    String? message;
    Data? data;

    SingleMantraModel({
        this.status,
        this.code,
        this.message,
        this.data,
    });

    factory SingleMantraModel.fromJson(Map<String, dynamic> json) => SingleMantraModel(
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
    String? imageUrl;
    String? accessType;
    String? imagethumb;
    bool? active;
    List<Mantra>? mantras;
    String? createdAt;
    String? updatedAt;
    int? v;

    Data({
        this.id,
        this.name,
        this.imageUrl,
        this.accessType,
        this.imagethumb,
        this.active,
        this.mantras,
        this.createdAt,
        this.updatedAt,
        this.v,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["_id"],
        name: json["name"] == null ? null : Name.fromJson(json["name"]),
        imageUrl: json["imageUrl"],
        accessType: json["accessType"],
        imagethumb: json["imagethumb"],
        active: json["active"],
        mantras: json["mantras"] == null ? [] : List<Mantra>.from(json["mantras"]!.map((x) => Mantra.fromJson(x))),
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name?.toJson(),
        "imageUrl": imageUrl,
        "accessType": accessType,
        "imagethumb": imagethumb,
        "active": active,
        "mantras": mantras == null ? [] : List<dynamic>.from(mantras!.map((x) => x.toJson())),
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
    };
}

class Mantra {
    AudioUrl? text;
    AudioUrl? audioUrl;
    int? position;
    bool? active;
    String? id;

    Mantra({
        this.text,
        this.audioUrl,
        this.position,
        this.active,
        this.id,
    });

    factory Mantra.fromJson(Map<String, dynamic> json) => Mantra(
        text: json["text"] == null ? null : AudioUrl.fromJson(json["text"]),
        audioUrl: json["audioUrl"] == null ? null : AudioUrl.fromJson(json["audioUrl"]),
        position: json["position"],
        active: json["active"],
        id: json["_id"],
    );

    Map<String, dynamic> toJson() => {
        "text": text?.toJson(),
        "audioUrl": audioUrl?.toJson(),
        "position": position,
        "active": active,
        "_id": id,
    };
}

class AudioUrl {
    String? hi;

    AudioUrl({
        this.hi,
    });

    factory AudioUrl.fromJson(Map<String, dynamic> json) => AudioUrl(
        hi: json["hi"],
    );

    Map<String, dynamic> toJson() => {
        "hi": hi,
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
