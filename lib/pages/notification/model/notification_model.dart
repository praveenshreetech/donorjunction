// To parse this JSON data, do
//
//     final notificationModel = notificationModelFromJson(jsonString);

// ignore_for_file: constant_identifier_names

import 'dart:convert';

NotificationModel notificationModelFromJson(String str) =>
    NotificationModel.fromJson(json.decode(str));

String notificationModelToJson(NotificationModel data) =>
    json.encode(data.toJson());

class NotificationModel {
  int? status;
  bool? success;
  List<NotificationData>? data;

  NotificationModel({
    this.status,
    this.success,
    this.data,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      NotificationModel(
        status: json["status"],
        success: json["success"],
        data: json["data"] == null
            ? []
            : List<NotificationData>.from(
                json["data"]!.map((x) => NotificationData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "success": success,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class NotificationData {
  String? id;
  String? publisher;
  String? dId;
  String? postId;
  String? content;
  String? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  NotificationData({
    this.id,
    this.publisher,
    this.dId,
    this.postId,
    this.content,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory NotificationData.fromJson(Map<String, dynamic> json) =>
      NotificationData(
        id: json["id"]?.toString(),
        publisher: json["publisher"]?.toString(),
        dId: json["d_id"]?.toString(),
        postId: json["post_id"]?.toString(),
        content: json["content"]?.toString(),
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
        "publisher": publisher,
        "d_id": dId,
        "post_id": postId,
        "content": content,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}
