// To parse this JSON data, do
//
//     final dailyPanchangModel = dailyPanchangModelFromJson(jsonString);

import 'dart:convert';

DailyPanchangModel dailyPanchangModelFromJson(String str) => DailyPanchangModel.fromJson(json.decode(str));

String dailyPanchangModelToJson(DailyPanchangModel data) => json.encode(data.toJson());

class DailyPanchangModel {
    bool? success;
    Data? data;

    DailyPanchangModel({
        this.success,
        this.data,
    });

    factory DailyPanchangModel.fromJson(Map<String, dynamic> json) => DailyPanchangModel(
        success: json["success"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "data": data?.toJson(),
    };
}

class Data {
    String? id;
    DateTime? date;
    Karana? tithi;
    Karana? nakshatra;
    Karana? karana;
    Karana? paksha;
    String? accessType;
    Karana? yoga;
    Karana? vaar;
    String? createdAt;
    String? updatedAt;
    int? v;
    String? dataId;

    Data({
        this.id,
        this.date,
        this.tithi,
        this.nakshatra,
        this.karana,
        this.paksha,
        this.accessType,
        this.yoga,
        this.vaar,
        this.createdAt,
        this.updatedAt,
        this.v,
        this.dataId,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["_id"],
        date: json["date"] == null ? null : DateTime.parse(json["date"]),
        tithi: json["tithi"] == null ? null : Karana.fromJson(json["tithi"]),
        nakshatra: json["nakshatra"] == null ? null : Karana.fromJson(json["nakshatra"]),
        karana: json["karana"] == null ? null : Karana.fromJson(json["karana"]),
        paksha: json["paksha"] == null ? null : Karana.fromJson(json["paksha"]),
        accessType: json["accessType"],
        yoga: json["yoga"] == null ? null : Karana.fromJson(json["yoga"]),
        vaar: json["vaar"] == null ? null : Karana.fromJson(json["vaar"]),
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        v: json["__v"],
        dataId: json["id"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "date": "${date!.year.toString().padLeft(4, '0')}-${date!.month.toString().padLeft(2, '0')}-${date!.day.toString().padLeft(2, '0')}",
        "tithi": tithi?.toJson(),
        "nakshatra": nakshatra?.toJson(),
        "karana": karana?.toJson(),
        "paksha": paksha?.toJson(),
        "accessType": accessType,
        "yoga": yoga?.toJson(),
        "vaar": vaar?.toJson(),
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v": v,
        "id": dataId,
    };
}

class Karana {
    String? hi;
    String? en;

    Karana({
        this.hi,
        this.en,
    });

    factory Karana.fromJson(Map<String, dynamic> json) => Karana(
        hi: json["hi"],
        en: json["en"],
    );

    Map<String, dynamic> toJson() => {
        "hi": hi,
        "en": en,
    };
}
