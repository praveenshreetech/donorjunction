// To parse this JSON data, do
//
//     final notificationViewModel = notificationViewModelFromJson(jsonString);

import 'dart:convert';

NotificationViewModel notificationViewModelFromJson(String str) =>
    NotificationViewModel.fromJson(json.decode(str));

String notificationViewModelToJson(NotificationViewModel data) =>
    json.encode(data.toJson());

class NotificationViewModel {
  int? status;
  bool? success;
  NotificationDeatil? data;

  NotificationViewModel({
    this.status,
    this.success,
    this.data,
  });

  factory NotificationViewModel.fromJson(Map<String, dynamic> json) =>
      NotificationViewModel(
        status: json["status"],
        success: json["success"],
        data: json["data"] == null
            ? null
            : NotificationDeatil.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "success": success,
        "data": data?.toJson(),
      };
}

class NotificationDeatil {
  String? id;
  String? bloodGroup;
  String? unit;
  String? image;
  String? validDate;
  String? description;
  String? publisherId;
  String? address;
  String? publisherType;
  String? status;
  String? latitude;
  String? longitude;
  DateTime? createdAt;
  DateTime? updatedAt;

  NotificationDeatil({
    this.id,
    this.bloodGroup,
    this.unit,
    this.image,
    this.validDate,
    this.description,
    this.publisherId,
    this.address,
    this.publisherType,
    this.status,
    this.latitude,
    this.longitude,
    this.createdAt,
    this.updatedAt,
  });

  factory NotificationDeatil.fromJson(Map<String, dynamic> json) =>
      NotificationDeatil(
        id: json["id"],
        bloodGroup: json["blood_group"],
        unit: json["unit"],
        image: json["image"],
        validDate: json["valid_date"],
        description: json["description"],
        publisherId: json["publisher_id"],
        address: json["address"],
        publisherType: json["publisher_type"],
        status: json["status"],
        latitude: json["latitude"],
        longitude: json["longitude"],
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
        "address": address,
        "publisher_type": publisherType,
        "status": status,
        "latitude": latitude,
        "longitude": longitude,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}
