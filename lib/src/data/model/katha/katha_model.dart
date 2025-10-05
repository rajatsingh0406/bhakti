// To parse this JSON data, do
//
//     final kathaModel = kathaModelFromJson(jsonString);

import 'dart:convert';

KathaModel kathaModelFromJson(String str) => KathaModel.fromJson(json.decode(str));

String kathaModelToJson(KathaModel data) => json.encode(data.toJson());

class KathaModel {
    String? status;
    int? code;
    String? message;
    List<KathaData>? data;

    KathaModel({
        this.status,
        this.code,
        this.message,
        this.data,
    });

    factory KathaModel.fromJson(Map<String, dynamic> json) => KathaModel(
        status: json["status"],
        code: json["code"],
        message: json["message"],
        data: json["data"] == null ? [] : List<KathaData>.from(json["data"]!.map((x) => KathaData.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "code": code,
        "message": message,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    };
}

class KathaData {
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
    String? accessType;
    String? createdAt;
    String? updatedAt;
    int? v;
    String? audioUrl;
    String? artiId;
    String? kathaCategoryId;

    KathaData({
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
        this.accessType,
        this.createdAt,
        this.updatedAt,
        this.v,
        this.audioUrl,
        this.artiId,
        this.kathaCategoryId,
    });

    factory KathaData.fromJson(Map<String, dynamic> json) => KathaData(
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
        accessType: json["accessType"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"],
        audioUrl: json["audioUrl"],
        artiId: json["artiId"],
        kathaCategoryId: json["kathaCategoryId"],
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
        "accessType": accessType,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
        "audioUrl": audioUrl,
        "artiId": artiId,
        "kathaCategoryId": kathaCategoryId,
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
