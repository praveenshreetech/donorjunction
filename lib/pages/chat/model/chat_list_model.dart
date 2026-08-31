// To parse this JSON data, do
//
//     final chatListModel = chatListModelFromJson(jsonString);

import 'dart:convert';

ChatListModel chatListModelFromJson(String str) =>
    ChatListModel.fromJson(json.decode(str));

String chatListModelToJson(ChatListModel data) => json.encode(data.toJson());

class ChatListModel {
  int? status;
  List<DonorChatList>? data;
  List<HChatList>? data1;

  ChatListModel({
    this.status,
    this.data,
    this.data1,
  });

  factory ChatListModel.fromJson(Map<String, dynamic> json) => ChatListModel(
        status: json["status"],
        data: json["data"] == null
            ? []
            : List<DonorChatList>.from(
                json["data"]!.map((x) => DonorChatList.fromJson(x))),
        data1: json["data1"] == null
            ? []
            : List<HChatList>.from(
                json["data1"]!.map((x) => HChatList.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
        "data1": data1 == null
            ? []
            : List<dynamic>.from(data1!.map((x) => x.toJson())),
      };
}

class DonorChatList {
  String? senderId;
  String? receiverId;

  DonorChatList({
    this.senderId,
    this.receiverId,
  });

  factory DonorChatList.fromJson(Map<String, dynamic> json) => DonorChatList(
        senderId: json["sender_id"]?.toString(),
        receiverId: json["receiver_id"]?.toString(),
      );

  Map<String, dynamic> toJson() => {
        "sender_id": senderId,
        "receiver_id": receiverId,
      };
}

class HChatList {
  String? hid;

  HChatList({
    this.hid,
  });

  factory HChatList.fromJson(Map<String, dynamic> json) => HChatList(
        hid: json["hid"]?.toString(),
      );

  Map<String, dynamic> toJson() => {
        "hid": hid,
      };
}
