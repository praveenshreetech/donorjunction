// To parse this JSON data, do
//
//     final certificationModel = certificationModelFromJson(jsonString);

import 'dart:convert';

CertificationModel certificationModelFromJson(String str) =>
    CertificationModel.fromJson(json.decode(str));

String certificationModelToJson(CertificationModel data) =>
    json.encode(data.toJson());

class CertificationModel {
  int? status;
  bool? success;
  List<CertificationData>? data;

  CertificationModel({
    this.status,
    this.success,
    this.data,
  });

  factory CertificationModel.fromJson(Map<String, dynamic> json) =>
      CertificationModel(
        status: json["status"],
        success: json["success"],
        data: json["data"] == null
            ? []
            : List<CertificationData>.from(
                json["data"]!.map((x) => CertificationData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "success": success,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class CertificationData {
  String? id;
  String? postId;
  String? donorId;
  String? issueDate;
  String? certificate;
  String? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  CertificationData({
    this.id,
    this.postId,
    this.donorId,
    this.issueDate,
    this.certificate,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory CertificationData.fromJson(Map<String, dynamic> json) =>
      CertificationData(
        id: json["id"],
        postId: json["post_id"],
        donorId: json["donor_id"],
        issueDate: json["issueDate"],
        certificate: json["certificate"],
        status: json["status"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "post_id": postId,
        "donor_id": donorId,
        "issueDate": issueDate,
        "certificate": certificate,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}
