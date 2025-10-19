// To parse this JSON data, do
//
//     final updatedUserModel = updatedUserModelFromJson(jsonString);

import 'dart:convert';

UpdatedUserModel updatedUserModelFromJson(String str) =>
    UpdatedUserModel.fromJson(json.decode(str));

String updatedUserModelToJson(UpdatedUserModel data) =>
    json.encode(data.toJson());

class UpdatedUserModel {
  String? status;
  int? code;
  String? message;
  Data? data;

  UpdatedUserModel({this.status, this.code, this.message, this.data});

  factory UpdatedUserModel.fromJson(Map<String, dynamic> json) =>
      UpdatedUserModel(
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
  Empty? empty;
  bool? isNew;
  Doc? doc;

  Data({this.empty, this.isNew, this.doc});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    empty: json["\u0024__"] == null ? null : Empty.fromJson(json["\u0024__"]),
    isNew: json["\u0024isNew"],
    doc: json["_doc"] == null ? null : Doc.fromJson(json["_doc"]),
  );

  Map<String, dynamic> toJson() => {
    "\u0024__": empty?.toJson(),
    "\u0024isNew": isNew,
    "_doc": doc?.toJson(),
  };
}

class Doc {
  String? id;
  String? name;
  String? mobileNumber;
  String? gender;
  bool? isVerified;
  dynamic otp;
  dynamic otpExpiry;
  String? role;
  bool? active;
  bool? isDeleted;
  int? loginAttempts;
  dynamic lockUntil;
  dynamic imageUrl;
  String? createdAt;
  String? updatedAt;
  int? v;
  dynamic otpExpiresAt;
  String? birthPlace;
  DateTime? dateOfBirth;
  String? email;
  String? state;
  String? timeOfBirth;
  String? activePlanEndDate;
  String? activePlanStartDate;
  List<ActivePlan>? activePlans;
  String? plainActive;
  String? uptoDateActivePlan;

  Doc({
    this.id,
    this.name,
    this.mobileNumber,
    this.gender,
    this.isVerified,
    this.otp,
    this.otpExpiry,
    this.role,
    this.active,
    this.isDeleted,
    this.loginAttempts,
    this.lockUntil,
    this.imageUrl,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.otpExpiresAt,
    this.birthPlace,
    this.dateOfBirth,
    this.email,
    this.state,
    this.timeOfBirth,
    this.activePlanEndDate,
    this.activePlanStartDate,
    this.activePlans,
    this.plainActive,
    this.uptoDateActivePlan,
  });

  factory Doc.fromJson(Map<String, dynamic> json) => Doc(
    id: json["_id"],
    name: json["name"],
    mobileNumber: json["mobileNumber"],
    gender: json["gender"],
    isVerified: json["isVerified"],
    otp: json["otp"],
    otpExpiry: json["otpExpiry"],
    role: json["role"],
    active: json["active"],
    isDeleted: json["isDeleted"],
    loginAttempts: json["loginAttempts"],
    lockUntil: json["lockUntil"],
    imageUrl: json["imageUrl"],
    createdAt: json["createdAt"],
    updatedAt: json["updatedAt"],
    v: json["__v"],
    otpExpiresAt: json["otpExpiresAt"],
    birthPlace: json["birthPlace"],
    dateOfBirth: json["dateOfBirth"] == null
        ? null
        : DateTime.parse(json["dateOfBirth"]),
    email: json["email"],
    state: json["state"],
    timeOfBirth: json["timeOfBirth"],
    activePlanEndDate: json["activePlanEndDate"],
    activePlanStartDate: json["activePlanStartDate"],
    activePlans: json["activePlans"] == null
        ? []
        : List<ActivePlan>.from(
            json["activePlans"]!.map((x) => ActivePlan.fromJson(x)),
          ),
    plainActive: json["plainActive"],
    uptoDateActivePlan: json["uptoDateActivePlan"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "name": name,
    "mobileNumber": mobileNumber,
    "gender": gender,
    "isVerified": isVerified,
    "otp": otp,
    "otpExpiry": otpExpiry,
    "role": role,
    "active": active,
    "isDeleted": isDeleted,
    "loginAttempts": loginAttempts,
    "lockUntil": lockUntil,
    "imageUrl": imageUrl,
    "createdAt": createdAt,
    "updatedAt": updatedAt,
    "__v": v,
    "otpExpiresAt": otpExpiresAt,
    "birthPlace": birthPlace,
    "dateOfBirth": dateOfBirth != null
        ? "${dateOfBirth!.year.toString().padLeft(4, '0')}-${dateOfBirth!.month.toString().padLeft(2, '0')}-${dateOfBirth!.day.toString().padLeft(2, '0')}"
        : null,
    "email": email,
    "state": state,
    "timeOfBirth": timeOfBirth,
    "activePlanEndDate": activePlanEndDate,
    "activePlanStartDate": activePlanStartDate,
    "activePlans": activePlans == null
        ? []
        : List<dynamic>.from(activePlans!.map((x) => x.toJson())),
    "plainActive": plainActive,
    "uptoDateActivePlan": uptoDateActivePlan,
  };
}

class ActivePlan {
  String? planId;
  String? startDate;
  String? endDate;
  String? id;
  String? activePlanId;

  ActivePlan({
    this.planId,
    this.startDate,
    this.endDate,
    this.id,
    this.activePlanId,
  });

  factory ActivePlan.fromJson(Map<String, dynamic> json) => ActivePlan(
    planId: json["planId"],
    startDate: json["startDate"],
    endDate: json["endDate"],
    id: json["_id"],
    activePlanId: json["id"],
  );

  Map<String, dynamic> toJson() => {
    "planId": planId,
    "startDate": startDate,
    "endDate": endDate,
    "_id": id,
    "id": activePlanId,
  };
}

class Empty {
  ActivePaths? activePaths;
  bool? skipId;

  Empty({this.activePaths, this.skipId});

  factory Empty.fromJson(Map<String, dynamic> json) => Empty(
    activePaths: json["activePaths"] == null
        ? null
        : ActivePaths.fromJson(json["activePaths"]),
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

  ActivePaths({this.paths, this.states});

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
  String? mobileNumber;
  String? name;
  String? gender;
  String? isVerified;
  String? otp;
  String? otpExpiry;
  String? role;
  String? active;
  String? isDeleted;
  String? loginAttempts;
  String? lockUntil;
  String? imageUrl;
  String? plainActive;
  String? uptoDateActivePlan;
  String? activePlanStartDate;
  String? activePlanEndDate;
  String? id;
  String? createdAt;
  String? updatedAt;
  String? v;
  String? otpExpiresAt;
  String? birthPlace;
  String? dateOfBirth;
  String? email;
  String? state;
  String? timeOfBirth;
  String? activePlans;

  Paths({
    this.mobileNumber,
    this.name,
    this.gender,
    this.isVerified,
    this.otp,
    this.otpExpiry,
    this.role,
    this.active,
    this.isDeleted,
    this.loginAttempts,
    this.lockUntil,
    this.imageUrl,
    this.plainActive,
    this.uptoDateActivePlan,
    this.activePlanStartDate,
    this.activePlanEndDate,
    this.id,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.otpExpiresAt,
    this.birthPlace,
    this.dateOfBirth,
    this.email,
    this.state,
    this.timeOfBirth,
    this.activePlans,
  });

  factory Paths.fromJson(Map<String, dynamic> json) => Paths(
    mobileNumber: json["mobileNumber"],
    name: json["name"],
    gender: json["gender"],
    isVerified: json["isVerified"],
    otp: json["otp"],
    otpExpiry: json["otpExpiry"],
    role: json["role"],
    active: json["active"],
    isDeleted: json["isDeleted"],
    loginAttempts: json["loginAttempts"],
    lockUntil: json["lockUntil"],
    imageUrl: json["imageUrl"],
    plainActive: json["plainActive"],
    uptoDateActivePlan: json["uptoDateActivePlan"],
    activePlanStartDate: json["activePlanStartDate"],
    activePlanEndDate: json["activePlanEndDate"],
    id: json["_id"],
    createdAt: json["createdAt"],
    updatedAt: json["updatedAt"],
    v: json["__v"],
    otpExpiresAt: json["otpExpiresAt"],
    birthPlace: json["birthPlace"],
    dateOfBirth: json["dateOfBirth"],
    email: json["email"],
    state: json["state"],
    timeOfBirth: json["timeOfBirth"],
    activePlans: json["activePlans"],
  );

  Map<String, dynamic> toJson() => {
    "mobileNumber": mobileNumber,
    "name": name,
    "gender": gender,
    "isVerified": isVerified,
    "otp": otp,
    "otpExpiry": otpExpiry,
    "role": role,
    "active": active,
    "isDeleted": isDeleted,
    "loginAttempts": loginAttempts,
    "lockUntil": lockUntil,
    "imageUrl": imageUrl,
    "plainActive": plainActive,
    "uptoDateActivePlan": uptoDateActivePlan,
    "activePlanStartDate": activePlanStartDate,
    "activePlanEndDate": activePlanEndDate,
    "_id": id,
    "createdAt": createdAt,
    "updatedAt": updatedAt,
    "__v": v,
    "otpExpiresAt": otpExpiresAt,
    "birthPlace": birthPlace,
    "dateOfBirth": dateOfBirth,
    "email": email,
    "state": state,
    "timeOfBirth": timeOfBirth,
    "activePlans": activePlans,
  };
}

class States {
  Default? require;
  Default? statesDefault;
  Map<String, bool>? init;

  States({this.require, this.statesDefault, this.init});

  factory States.fromJson(Map<String, dynamic> json) => States(
    require: json["require"] == null ? null : Default.fromJson(json["require"]),
    statesDefault: json["default"] == null
        ? null
        : Default.fromJson(json["default"]),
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

  factory Default.fromJson(Map<String, dynamic> json) => Default();

  Map<String, dynamic> toJson() => {};
}
