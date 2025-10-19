// To parse this JSON data, do
//
//     final userModel = userModelFromJson(jsonString);

import 'dart:convert';

UserModel userModelFromJson(String str) => UserModel.fromJson(json.decode(str));

String userModelToJson(UserModel data) => json.encode(data.toJson());

class UserModel {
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
  String? imageUrl;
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
  bool? hasActivePlan;
  List<ActivePlan>? currentActivePlans;
  String? userModelId;

  UserModel({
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
    this.hasActivePlan,
    this.currentActivePlans,
    this.userModelId,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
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
    hasActivePlan: json["hasActivePlan"],
    currentActivePlans: json["currentActivePlans"] == null
        ? []
        : List<ActivePlan>.from(
            json["currentActivePlans"]!.map((x) => ActivePlan.fromJson(x)),
          ),
    userModelId: json["id"],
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
    "hasActivePlan": hasActivePlan,
    "currentActivePlans": currentActivePlans == null
        ? []
        : List<dynamic>.from(currentActivePlans!.map((x) => x.toJson())),
    "id": userModelId,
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
