// To parse this JSON data, do
//
//     final singleWallpaperModel = singleWallpaperModelFromJson(jsonString);

import 'dart:convert';

SingleWallpaperModel singleWallpaperModelFromJson(String str) => SingleWallpaperModel.fromJson(json.decode(str));

String singleWallpaperModelToJson(SingleWallpaperModel data) => json.encode(data.toJson());

class SingleWallpaperModel {
    String? status;
    int? code;
    String? message;
    Data? data;

    SingleWallpaperModel({
        this.status,
        this.code,
        this.message,
        this.data,
    });

    factory SingleWallpaperModel.fromJson(Map<String, dynamic> json) => SingleWallpaperModel(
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

    Data({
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

    factory Data.fromJson(Map<String, dynamic> json) => Data(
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
