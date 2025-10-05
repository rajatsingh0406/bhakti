// To parse this JSON data, do
//
//     final japMalaModel = japMalaModelFromJson(jsonString);

import 'dart:convert';

JapMalaModel japMalaModelFromJson(String str) => JapMalaModel.fromJson(json.decode(str));

String japMalaModelToJson(JapMalaModel data) => json.encode(data.toJson());

class JapMalaModel {
    String? status;
    int? code;
    String? message;
    List<JapMalaData>? data;

    JapMalaModel({
        this.status,
        this.code,
        this.message,
        this.data,
    });

    factory JapMalaModel.fromJson(Map<String, dynamic> json) => JapMalaModel(
        status: json["status"],
        code: json["code"],
        message: json["message"],
        data: json["data"] == null ? [] : List<JapMalaData>.from(json["data"]!.map((x) => JapMalaData.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "code": code,
        "message": message,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    };
}

class JapMalaData {
    String? id;
    String? datumId;
    Description? title;
    Description? description;
    List<Name>? names;
    String? type;
    int? count;
    bool? active;
    String? createdAt;
    String? updatedAt;
    int? v;
    String? imageUrl;
    String? accessType;
    String? uid;

    JapMalaData({
        this.id,
        this.datumId,
        this.title,
        this.description,
        this.names,
        this.type,
        this.count,
        this.active,
        this.createdAt,
        this.updatedAt,
        this.v,
        this.imageUrl,
        this.accessType,
        this.uid,
    });

    factory JapMalaData.fromJson(Map<String, dynamic> json) => JapMalaData(
        id: json["_id"],
        datumId: json["id"],
        title: json["title"] == null ? null : Description.fromJson(json["title"]),
        description: json["description"] == null ? null : Description.fromJson(json["description"]),
        names: json["names"] == null ? [] : List<Name>.from(json["names"]!.map((x) => Name.fromJson(x))),
        type: json["type"],
        count: json["count"],
        active: json["active"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"],
        imageUrl: json["imageUrl"],
        accessType: json["accessType"],
        uid: json["uid"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "id": datumId,
        "title": title?.toJson(),
        "description": description?.toJson(),
        "names": names == null ? [] : List<dynamic>.from(names!.map((x) => x.toJson())),
        "type": type,
        "count": count,
        "active": active,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
        "imageUrl": imageUrl,
        "accessType": accessType,
        "uid": uid,
    };
}

class Description {
    String? en;
    String? hi;

    Description({
        this.en,
        this.hi,
    });

    factory Description.fromJson(Map<String, dynamic> json) => Description(
        en: json["en"],
        hi: json["hi"],
    );

    Map<String, dynamic> toJson() => {
        "en": en,
        "hi": hi,
    };
}

class Name {
    Description? name;
    Description? meaning;
    String? id;
    String? nameId;

    Name({
        this.name,
        this.meaning,
        this.id,
        this.nameId,
    });

    factory Name.fromJson(Map<String, dynamic> json) => Name(
        name: json["name"] == null ? null : Description.fromJson(json["name"]),
        meaning: json["meaning"] == null ? null : Description.fromJson(json["meaning"]),
        id: json["_id"],
        nameId: json["id"],
    );

    Map<String, dynamic> toJson() => {
        "name": name?.toJson(),
        "meaning": meaning?.toJson(),
        "_id": id,
        "id": nameId,
    };
}
