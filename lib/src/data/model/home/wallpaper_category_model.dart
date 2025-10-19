// To parse this JSON data, do
//
//     final wallpaperCategoryModel = wallpaperCategoryModelFromJson(jsonString);

import 'dart:convert';

WallpaperCategoryModel wallpaperCategoryModelFromJson(String str) => WallpaperCategoryModel.fromJson(json.decode(str));

String wallpaperCategoryModelToJson(WallpaperCategoryModel data) => json.encode(data.toJson());

class WallpaperCategoryModel {
    String? status;
    List<Datum>? data;

    WallpaperCategoryModel({
        this.status,
        this.data,
    });

    factory WallpaperCategoryModel.fromJson(Map<String, dynamic> json) => WallpaperCategoryModel(
        status: json["status"],
        data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    };
}

class Datum {
    String? id;
    Name? name;
    String? description;
    String? imageUrl;
    String? imagethumb;
    bool? isActive;
    String? createdAt;
    String? updatedAt;
    int? v;

    Datum({
        this.id,
        this.name,
        this.description,
        this.imageUrl,
        this.imagethumb,
        this.isActive,
        this.createdAt,
        this.updatedAt,
        this.v,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["_id"],
        name: json["name"] == null ? null : Name.fromJson(json["name"]),
        description: json["description"],
        imageUrl: json["imageUrl"],
        imagethumb: json["imagethumb"],
        isActive: json["isActive"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name?.toJson(),
        "description": description,
        "imageUrl": imageUrl,
        "imagethumb": imagethumb,
        "isActive": isActive,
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
