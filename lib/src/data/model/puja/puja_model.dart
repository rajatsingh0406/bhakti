// To parse this JSON data, do
//
//     final pujaModel = pujaModelFromJson(jsonString);

import 'dart:convert';

List<PujaModel> pujaModelFromJson(String str) => List<PujaModel>.from(json.decode(str).map((x) => PujaModel.fromJson(x)));

String pujaModelToJson(List<PujaModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class PujaModel {
    Empty? empty;
    bool? isNew;
    Doc? doc;
    Name? name;

    PujaModel({
        this.empty,
        this.isNew,
        this.doc,
        this.name,
    });

    factory PujaModel.fromJson(Map<String, dynamic> json) => PujaModel(
        empty: json["\u0024__"] == null ? null : Empty.fromJson(json["\u0024__"]),
        isNew: json["\u0024isNew"],
        doc: json["_doc"] == null ? null : Doc.fromJson(json["_doc"]),
        name: json["name"] == null ? null : Name.fromJson(json["name"]),
    );

    Map<String, dynamic> toJson() => {
        "\u0024__": empty?.toJson(),
        "\u0024isNew": isNew,
        "_doc": doc?.toJson(),
        "name": name?.toJson(),
    };
}

class Doc {
    String? id;
    String? name;
    bool? active;
    int? position;
    String? accessType;
    String? imageUrl;
    String? imagethumb;
    String? createdAt;
    String? updatedAt;
    int? v;

    Doc({
        this.id,
        this.name,
        this.active,
        this.position,
        this.accessType,
        this.imageUrl,
        this.imagethumb,
        this.createdAt,
        this.updatedAt,
        this.v,
    });

    factory Doc.fromJson(Map<String, dynamic> json) => Doc(
        id: json["_id"],
        name: json["name"],
        active: json["active"],
        position: json["position"],
        accessType: json["accessType"],
        imageUrl: json["imageUrl"],
        imagethumb: json["imagethumb"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name,
        "active": active,
        "position": position,
        "accessType": accessType,
        "imageUrl": imageUrl,
        "imagethumb": imagethumb,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
    };
}

class Empty {
    ActivePaths? activePaths;
    bool? skipId;

    Empty({
        this.activePaths,
        this.skipId,
    });

    factory Empty.fromJson(Map<String, dynamic> json) => Empty(
        activePaths: json["activePaths"] == null ? null : ActivePaths.fromJson(json["activePaths"]),
        skipId: json["skipId"],
    );

    Map<String, dynamic> toJson() => {
        "activePaths": activePaths?.toJson(),
        "skipId": skipId,
    };
}

class ActivePaths {
    Paths? paths;
    States? states;

    ActivePaths({
        this.paths,
        this.states,
    });

    factory ActivePaths.fromJson(Map<String, dynamic> json) => ActivePaths(
        paths: json["paths"] == null ? null : Paths.fromJson(json["paths"]),
        states: json["states"] == null ? null : States.fromJson(json["states"]),
    );

    Map<String, dynamic> toJson() => {
        "paths": paths?.toJson(),
        "states": states?.toJson(),
    };
}

class Paths {
    String? name;
    String? active;
    String? position;
    String? accessType;
    String? imageUrl;
    String? imagethumb;
    String? id;
    String? createdAt;
    String? updatedAt;
    String? v;

    Paths({
        this.name,
        this.active,
        this.position,
        this.accessType,
        this.imageUrl,
        this.imagethumb,
        this.id,
        this.createdAt,
        this.updatedAt,
        this.v,
    });

    factory Paths.fromJson(Map<String, dynamic> json) => Paths(
        name: json["name"],
        active: json["active"],
        position: json["position"],
        accessType: json["accessType"],
        imageUrl: json["imageUrl"],
        imagethumb: json["imagethumb"],
        id: json["_id"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"],
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "active": active,
        "position": position,
        "accessType": accessType,
        "imageUrl": imageUrl,
        "imagethumb": imagethumb,
        "_id": id,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
    };
}

class States {
    Default? require;
    Default? statesDefault;
    Map<String, bool>? init;

    States({
        this.require,
        this.statesDefault,
        this.init,
    });

    factory States.fromJson(Map<String, dynamic> json) => States(
        require: json["require"] == null ? null : Default.fromJson(json["require"]),
        statesDefault: json["default"] == null ? null : Default.fromJson(json["default"]),
        init: Map.from(json["init"]!).map((k, v) => MapEntry<String, bool>(k, v)),
    );

    Map<String, dynamic> toJson() => {
        "require": require?.toJson(),
        "default": statesDefault?.toJson(),
        "init": Map.from(init!).map((k, v) => MapEntry<String, dynamic>(k, v)),
    };
}

class Default {
    Default();

    factory Default.fromJson(Map<String, dynamic> json) => Default(
    );

    Map<String, dynamic> toJson() => {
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
