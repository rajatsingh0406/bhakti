// To parse this JSON data, do
//
//     final kathaCategoryModel = kathaCategoryModelFromJson(jsonString);

import 'dart:convert';

KathaCategoryModel kathaCategoryModelFromJson(String str) => KathaCategoryModel.fromJson(json.decode(str));

String kathaCategoryModelToJson(KathaCategoryModel data) => json.encode(data.toJson());

class KathaCategoryModel {
    String? status;
    int? code;
    String? message;
    List<Category>? categories;
    List<Katha>? uncategorizedKathas;

    KathaCategoryModel({
        this.status,
        this.code,
        this.message,
        this.categories,
        this.uncategorizedKathas,
    });

    factory KathaCategoryModel.fromJson(Map<String, dynamic> json) => KathaCategoryModel(
        status: json["status"],
        code: json["code"],
        message: json["message"],
        categories: json["categories"] == null ? [] : List<Category>.from(json["categories"]!.map((x) => Category.fromJson(x))),
        uncategorizedKathas: json["uncategorizedKathas"] == null ? [] : List<Katha>.from(json["uncategorizedKathas"]!.map((x) => Katha.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "code": code,
        "message": message,
        "categories": categories == null ? [] : List<dynamic>.from(categories!.map((x) => x.toJson())),
        "uncategorizedKathas": uncategorizedKathas == null ? [] : List<dynamic>.from(uncategorizedKathas!.map((x) => x.toJson())),
    };
}

class Category {
    String? id;
    Name? name;
    bool? isActive;
    String? createdAt;
    String? updatedAt;
    int? v;
    String? imageUrl;
    String? imagethumb;
    bool? isCategory;
    List<Katha>? kathas;

    Category({
        this.id,
        this.name,
        this.isActive,
        this.createdAt,
        this.updatedAt,
        this.v,
        this.imageUrl,
        this.imagethumb,
        this.isCategory,
        this.kathas,
    });

    factory Category.fromJson(Map<String, dynamic> json) => Category(
        id: json["_id"],
        name: json["name"] == null ? null : Name.fromJson(json["name"]),
        isActive: json["isActive"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"],
        imageUrl: json["imageUrl"],
        imagethumb: json["imagethumb"],
        isCategory: json["isCategory"],
        kathas: json["kathas"] == null ? [] : List<Katha>.from(json["kathas"]!.map((x) => Katha.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name?.toJson(),
        "isActive": isActive,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
        "imageUrl": imageUrl,
        "imagethumb": imagethumb,
        "isCategory": isCategory,
        "kathas": kathas == null ? [] : List<dynamic>.from(kathas!.map((x) => x.toJson())),
    };
}

class Katha {
    String? id;
    Name? name;
    String? date;
    Name? paksh;
    Time? time;
    Mantra? mantra;
    Name? pujaVidhi;
    PujaSamagri? pujaSamagri;
    Name? pujaMahatva;
    bool? active;
    int? position;
    String? imageUrl;
    String? imagethumb;
    String? audioUrl;
    String? kathaCategoryId;
    String? accessType;
    String? createdAt;
    String? updatedAt;
    int? v;
    Prarambh? prarambh;
    Prarambh? samapt;
    String? artiId;
    bool? isCategory;

    Katha({
        this.id,
        this.name,
        this.date,
        this.paksh,
        this.time,
        this.mantra,
        this.pujaVidhi,
        this.pujaSamagri,
        this.pujaMahatva,
        this.active,
        this.position,
        this.imageUrl,
        this.imagethumb,
        this.audioUrl,
        this.kathaCategoryId,
        this.accessType,
        this.createdAt,
        this.updatedAt,
        this.v,
        this.prarambh,
        this.samapt,
        this.artiId,
        this.isCategory,
    });

    factory Katha.fromJson(Map<String, dynamic> json) => Katha(
        id: json["_id"],
        name: json["name"] == null ? null : Name.fromJson(json["name"]),
        date: json["date"],
        paksh: json["paksh"] == null ? null : Name.fromJson(json["paksh"]),
        time: json["time"] == null ? null : Time.fromJson(json["time"]),
        mantra: json["mantra"] == null ? null : Mantra.fromJson(json["mantra"]),
        pujaVidhi: json["pujaVidhi"] == null ? null : Name.fromJson(json["pujaVidhi"]),
        pujaSamagri: json["pujaSamagri"] == null ? null : PujaSamagri.fromJson(json["pujaSamagri"]),
        pujaMahatva: json["pujaMahatva"] == null ? null : Name.fromJson(json["pujaMahatva"]),
        active: json["active"],
        position: json["position"],
        imageUrl: json["imageUrl"],
        imagethumb: json["imagethumb"],
        audioUrl: json["audioUrl"],
        kathaCategoryId: json["kathaCategoryId"],
        accessType: json["accessType"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"],
        prarambh: json["prarambh"] == null ? null : Prarambh.fromJson(json["prarambh"]),
        samapt: json["samapt"] == null ? null : Prarambh.fromJson(json["samapt"]),
        artiId: json["artiId"],
        isCategory: json["isCategory"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name?.toJson(),
        "date": date,
        "paksh": paksh?.toJson(),
        "time": time?.toJson(),
        "mantra": mantra?.toJson(),
        "pujaVidhi": pujaVidhi?.toJson(),
        "pujaSamagri": pujaSamagri?.toJson(),
        "pujaMahatva": pujaMahatva?.toJson(),
        "active": active,
        "position": position,
        "imageUrl": imageUrl,
        "imagethumb": imagethumb,
        "audioUrl": audioUrl,
        "kathaCategoryId": kathaCategoryId,
        "accessType": accessType,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
        "prarambh": prarambh?.toJson(),
        "samapt": samapt?.toJson(),
        "artiId": artiId,
        "isCategory": isCategory,
    };
}

class Mantra {
    String? hi;

    Mantra({
        this.hi,
    });

    factory Mantra.fromJson(Map<String, dynamic> json) => Mantra(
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

class Prarambh {
    Prarambh();

    factory Prarambh.fromJson(Map<String, dynamic> json) => Prarambh(
    );

    Map<String, dynamic> toJson() => {
    };
}

class PujaSamagri {
    List<String>? hi;
    List<String>? en;

    PujaSamagri({
        this.hi,
        this.en,
    });

    factory PujaSamagri.fromJson(Map<String, dynamic> json) => PujaSamagri(
        hi: json["hi"] == null ? [] : List<String>.from(json["hi"]!.map((x) => x)),
        en: json["en"] == null ? [] : List<String>.from(json["en"]!.map((x) => x)),
    );

    Map<String, dynamic> toJson() => {
        "hi": hi == null ? [] : List<dynamic>.from(hi!.map((x) => x)),
        "en": en == null ? [] : List<dynamic>.from(en!.map((x) => x)),
    };
}

class Time {
    String? start;
    String? end;

    Time({
        this.start,
        this.end,
    });

    factory Time.fromJson(Map<String, dynamic> json) => Time(
        start: json["start"],
        end: json["end"],
    );

    Map<String, dynamic> toJson() => {
        "start": start,
        "end": end,
    };
}
