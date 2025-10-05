// To parse this JSON data, do
//
//     final wallpaperModel = wallpaperModelFromJson(jsonString);

import 'dart:convert';

WallpaperModel wallpaperModelFromJson(String str) => WallpaperModel.fromJson(json.decode(str));

String wallpaperModelToJson(WallpaperModel data) => json.encode(data.toJson());

class WallpaperModel {
    String? status;
    int? code;
    String? message;
    List<Datum>? data;

    WallpaperModel({
        this.status,
        this.code,
        this.message,
        this.data,
    });

    factory WallpaperModel.fromJson(Map<String, dynamic> json) => WallpaperModel(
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
    String? godName;
    String? imageUrl;
    String? imagethumb;
    int? views;
    int? likes;
    int? downloads;
    int? position;
    String? accessType;
    bool? active;
    String? createdAt;
    String? updatedAt;
    int? v;

    Datum({
        this.id,
        this.godName,
        this.imageUrl,
        this.imagethumb,
        this.views,
        this.likes,
        this.downloads,
        this.position,
        this.accessType,
        this.active,
        this.createdAt,
        this.updatedAt,
        this.v,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["_id"],
        godName: json["godName"],
        imageUrl: json["imageUrl"],
        imagethumb: json["imagethumb"],
        views: json["views"],
        likes: json["likes"],
        downloads: json["downloads"],
        position: json["position"],
        accessType: json["accessType"],
        active: json["active"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "godName": godName,
        "imageUrl": imageUrl,
        "imagethumb": imagethumb,
        "views": views,
        "likes": likes,
        "downloads": downloads,
        "position": position,
        "accessType": accessType,
        "active": active,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
    };
}
