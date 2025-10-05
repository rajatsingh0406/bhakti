// To parse this JSON data, do
//
//     final mantraModel = mantraModelFromJson(jsonString);

import 'dart:convert';

MantraModel mantraModelFromJson(String str) => MantraModel.fromJson(json.decode(str));

String mantraModelToJson(MantraModel data) => json.encode(data.toJson());

class MantraModel {
    String? status;
    int? code;
    String? message;
    List<MantraData>? data;

    MantraModel({
        this.status,
        this.code,
        this.message,
        this.data,
    });

    factory MantraModel.fromJson(Map<String, dynamic> json) => MantraModel(
        status: json["status"],
        code: json["code"],
        message: json["message"],
        data: json["data"] == null ? [] : List<MantraData>.from(json["data"]!.map((x) => MantraData.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "code": code,
        "message": message,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    };
}

class MantraData {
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

    MantraData({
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

    factory MantraData.fromJson(Map<String, dynamic> json) => MantraData(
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
