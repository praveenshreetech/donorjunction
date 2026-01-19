// To parse this JSON data, do
//
//     final postReqModel = postReqModelFromJson(jsonString);

import 'dart:convert';

PostReqModel postReqModelFromJson(String str) =>
    PostReqModel.fromJson(json.decode(str));

String postReqModelToJson(PostReqModel data) => json.encode(data.toJson());

class PostReqModel {
  List<PostReq>? data;

  PostReqModel({
    this.data,
  });

  factory PostReqModel.fromJson(Map<String, dynamic> json) => PostReqModel(
        data: json["data"] == null
            ? []
            : List<PostReq>.from(json["data"]!.map((x) => PostReq.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class PostReq {
  String? id;
  String? postType;
  String? donorId;
  String? name;
  String? mobileNumber;
  String? postId;
  String? bloodGroup;
  String? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  PostReq({
    this.id,
    this.postType,
    this.donorId,
    this.name,
    this.mobileNumber,
    this.postId,
    this.bloodGroup,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory PostReq.fromJson(Map<String, dynamic> json) => PostReq(
        id: json["id"],
        postType: json["post_type"],
        donorId: json["donor_id"],
        name: json["name"],
        mobileNumber: json["mobile_number"],
        postId: json["post_id"],
        bloodGroup: json["blood_group"],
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
        "post_type": postType,
        "donor_id": donorId,
        "name": name,
        "mobile_number": mobileNumber,
        "post_id": postId,
        "blood_group": bloodGroup,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}
