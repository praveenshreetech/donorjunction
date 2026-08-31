// To parse this JSON data, do
//
//     final hospitalModel = hospitalModelFromJson(jsonString);

import 'dart:convert';

HospitalModel hospitalModelFromJson(String str) =>
    HospitalModel.fromJson(json.decode(str));

String hospitalModelToJson(HospitalModel data) => json.encode(data.toJson());

class HospitalModel {
  int? status;
  bool? success;
  HospitalDetails? data;

  HospitalModel({
    this.status,
    this.success,
    this.data,
  });

  factory HospitalModel.fromJson(Map<String, dynamic> json) => HospitalModel(
        status: json["status"],
        success: json["success"],
        data: json["data"] == null
            ? null
            : HospitalDetails.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "success": success,
        "data": data?.toJson(),
      };
}

class HospitalDetails {
  String? id;
  String? hospitalId;
  String? category;
  String? hospitalName;
  String? hospitalEmail;
  String? licenseNo;
  String? licenseImg;
  String? mobileNo;
  String? otp;
  String? latitude;
  String? longitude;
  String? address;
  String? city;
  String? state;
  String? country;
  String? hospitalImages;
  String? pincode;
  String? otpStatus;
  String? fcmKey;
  String? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  HospitalDetails({
    this.id,
    this.hospitalId,
    this.category,
    this.hospitalName,
    this.hospitalEmail,
    this.licenseNo,
    this.licenseImg,
    this.mobileNo,
    this.otp,
    this.latitude,
    this.longitude,
    this.address,
    this.city,
    this.state,
    this.country,
    this.hospitalImages,
    this.pincode,
    this.otpStatus,
    this.fcmKey,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory HospitalDetails.fromJson(Map<String, dynamic> json) =>
      HospitalDetails(
        id: json["id"]?.toString(),
        hospitalId: json["hospital_id"]?.toString(),
        category: json["category"]?.toString(),
        hospitalName: json["hospital_name"]?.toString(),
        hospitalEmail: json["hospital_email"]?.toString(),
        licenseNo: json["license_no"]?.toString(),
        licenseImg: json["license_img"]?.toString(),
        mobileNo: json["mobile_no"]?.toString(),
        otp: json["otp"]?.toString(),
        latitude: json["latitude"]?.toString(),
        longitude: json["longitude"]?.toString(),
        address: json["address"]?.toString(),
        city: json["city"]?.toString(),
        state: json["state"]?.toString(),
        country: json["country"]?.toString(),
        hospitalImages: json["hospital_images"]?.toString(),
        pincode: json["pincode"]?.toString(),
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
        "hospital_id": hospitalId,
        "category": category,
        "hospital_name": hospitalName,
        "hospital_email": hospitalEmail,
        "license_no": licenseNo,
        "license_img": licenseImg,
        "mobile_no": mobileNo,
        "otp": otp,
        "latitude": latitude,
        "longitude": longitude,
        "address": address,
        "city": city,
        "state": state,
        "country": country,
        "hospital_images": hospitalImages,
        "pincode": pincode,
        "otp_status": otpStatus,
        "fcm_key": fcmKey,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}
