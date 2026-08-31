// To parse this JSON data, do
//
//     final donorModel = donorModelFromJson(jsonString);

import 'dart:convert';

DonorModel donorModelFromJson(String str) =>
    DonorModel.fromJson(json.decode(str));

String donorModelToJson(DonorModel data) => json.encode(data.toJson());

class DonorModel {
  int? status;
  bool? success;
  DonorData? data;

  DonorModel({
    this.status,
    this.success,
    this.data,
  });

  factory DonorModel.fromJson(Map<String, dynamic> json) => DonorModel(
        status: json["status"],
        success: json["success"],
        data: json["data"] == null ? null : DonorData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "success": success,
        "data": data?.toJson(),
      };
}

class DonorData {
  String? id;
  String? username;
  String? name;
  String? dateOfBirth;
  String? gmail;
  String? gender;
  String? image;
  String? bloodGroup;
  String? lastDonate;
  String? mobileNumber;
  String? address;
  String? country;
  String? state;
  String? city;
  String? pinCode;
  String? latitude;
  String? longitude;
  String? otp;
  String? otpStatus;
  String? fcmKey;
  String? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  DonorData({
    this.id,
    this.username,
    this.name,
    this.dateOfBirth,
    this.gmail,
    this.gender,
    this.image,
    this.bloodGroup,
    this.lastDonate,
    this.mobileNumber,
    this.address,
    this.country,
    this.state,
    this.city,
    this.pinCode,
    this.latitude,
    this.longitude,
    this.otp,
    this.otpStatus,
    this.fcmKey,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory DonorData.fromJson(Map<String, dynamic> json) => DonorData(
        id: json["id"]?.toString(),
        username: json["username"]?.toString(),
        name: json["name"]?.toString(),
        dateOfBirth: json["date_of_birth"]?.toString(),
        gmail: json["gmail"]?.toString(),
        gender: json["gender"]?.toString(),
        image: json["image"]?.toString(),
        bloodGroup: json["blood_group"]?.toString(),
        lastDonate: json["last_donate"]?.toString(),
        mobileNumber: json["mobile_number"]?.toString(),
        address: json["address"]?.toString(),
        country: json["country"]?.toString(),
        state: json["state"]?.toString(),
        city: json["city"]?.toString(),
        pinCode: json["pin_code"]?.toString(),
        latitude: json["latitude"]?.toString(),
        longitude: json["longitude"]?.toString(),
        otp: json["otp"]?.toString(),
        otpStatus: json["otp_status"]?.toString(),
        fcmKey: json["fcm_key"]?.toString(),
        status: json["status"]?.toString(),
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "username": username,
        "name": name,
        "date_of_birth": dateOfBirth,
        "gmail": gmail,
        "gender": gender,
        "image": image,
        "blood_group": bloodGroup,
        "last_donate": lastDonate,
        "mobile_number": mobileNumber,
        "address": address,
        "country": country,
        "state": state,
        "city": city,
        "pin_code": pinCode,
        "latitude": latitude,
        "longitude": longitude,
        "otp": otp,
        "otp_status": otpStatus,
        "fcm_key": fcmKey,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}
