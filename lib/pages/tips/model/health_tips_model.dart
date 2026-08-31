// To parse this JSON data, do
//
//     final healthTipsModel = healthTipsModelFromJson(jsonString);

import 'dart:convert';

HealthTipsModel healthTipsModelFromJson(String str) =>
    HealthTipsModel.fromJson(json.decode(str));

String healthTipsModelToJson(HealthTipsModel data) =>
    json.encode(data.toJson());

class HealthTipsModel {
  int? status;
  bool? success;
  List<TipsData>? data;

  HealthTipsModel({
    this.status,
    this.success,
    this.data,
  });

  factory HealthTipsModel.fromJson(Map<String, dynamic> json) =>
      HealthTipsModel(
        status: json["status"],
        success: json["success"],
        data: json["data"] == null
            ? []
            : List<TipsData>.from(
                json["data"]!.map((x) => TipsData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "success": success,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class TipsData {
  String? id;
  String? category;
  String? title;
  String? image;
  String? description;
  String? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  TipsData({
    this.id,
    this.category,
    this.title,
    this.image,
    this.description,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory TipsData.fromJson(Map<String, dynamic> json) => TipsData(
        id: json["id"]?.toString(),
        category: json["category"]?.toString(),
        title: json["title"]?.toString(),
        image: json["image"]?.toString(),
        description: json["description"]?.toString(),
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
        "category": category,
        "title": title,
        "image": image,
        "description": description,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}
