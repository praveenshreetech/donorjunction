// To parse this JSON data, do
//
//     final allPostModel = allPostModelFromJson(jsonString);

import 'dart:convert';

AllPostModel allPostModelFromJson(String str) =>
    AllPostModel.fromJson(json.decode(str));

String allPostModelToJson(AllPostModel data) => json.encode(data.toJson());

class AllPostModel {
  int? status;
  bool? success;
  List<PostData>? data;

  AllPostModel({
    this.status,
    this.success,
    this.data,
  });

  factory AllPostModel.fromJson(Map<String, dynamic> json) => AllPostModel(
        status: json["status"],
        success: json["success"],
        data: json["data"] == null
            ? []
            : List<PostData>.from(
                json["data"]!.map((x) => PostData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "success": success,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class PostData {
  String? id;
  String? bloodGroup;
  String? unit;
  String? image;
  String? validDate;
  String? description;
  String? publisherId;
  String? publisherName;
  String? publisherImage;
  String? publisherMobile;
  String? address;
  String? publisherType;
  String? status;
  String? latitude;
  String? longitude;
  DateTime? createdAt;
  DateTime? updatedAt;

  PostData({
    this.id,
    this.bloodGroup,
    this.unit,
    this.image,
    this.validDate,
    this.description,
    this.publisherId,
    this.publisherName,
    this.publisherImage,
    this.publisherMobile,
    this.address,
    this.publisherType,
    this.status,
    this.latitude,
    this.longitude,
    this.createdAt,
    this.updatedAt,
  });

  factory PostData.fromJson(Map<String, dynamic> json) => PostData(
        id: json["id"]?.toString(),
        bloodGroup: json["blood_group"]?.toString(),
        unit: json["unit"]?.toString(),
        image: json["image"]?.toString(),
        validDate: json["valid_date"]?.toString(),
        description: json["description"]?.toString(),
        publisherId: json["publisher_id"]?.toString(),
        publisherName: json["publisher_name"]?.toString(),
        publisherImage: json["publisher_image"]?.toString(),
        publisherMobile: json["publisher_mobile"]?.toString(),
        address: json["address"]?.toString(),
        publisherType: json["publisher_type"]?.toString(),
        status: json["status"]?.toString(),
        latitude: json["latitude"]?.toString(),
        longitude: json["longitude"]?.toString(),
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "blood_group": bloodGroup,
        "unit": unit,
        "image": image,
        "valid_date": validDate,
        "description": description,
        "publisher_id": publisherId,
        "publisher_name": publisherName,
        "publisher_image": publisherImage,
        "publisher_mobile": publisherMobile,
        "address": address,
        "publisher_type": publisherType,
        "status": status,
        "latitude": latitude,
        "longitude": longitude,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}
