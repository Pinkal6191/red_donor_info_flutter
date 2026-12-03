import 'dart:convert';

ChatDetailResponse chatDetailResponseFromJson(String str) =>
    ChatDetailResponse.fromJson(json.decode(str));

String chatDetailResponseToJson(ChatDetailResponse data) =>
    json.encode(data.toJson());

class ChatDetailResponse {
  List<ChatMessageModel>? msgdata;
  int? success;
  String? message;

  ChatDetailResponse({
    this.msgdata,
    this.success,
    this.message,
  });

  factory ChatDetailResponse.fromJson(Map<String, dynamic> json) => ChatDetailResponse(
    msgdata: json["msgdata"] == null
        ? []
        : List<ChatMessageModel>.from(
        json["msgdata"].map((x) => ChatMessageModel.fromJson(x))),
    success: json["success"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "msgdata": msgdata == null
        ? []
        : List<dynamic>.from(msgdata!.map((x) => x.toJson())),
    "success": success,
    "message": message,
  };
}

class ChatMessageModel {
  String? msgId;
  String? senderId;
  String? receiverId;
  String? msgText;
  String? msgDate;
  String? msgTime;
  String? msgIsRead;

  ChatMessageModel({
    this.msgId,
    this.senderId,
    this.receiverId,
    this.msgText,
    this.msgDate,
    this.msgTime,
    this.msgIsRead,
  });

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) => ChatMessageModel(
    msgId: json["msg_id"],
    senderId: json["sender_id"],
    receiverId: json["receiver_id"],
    msgText: json["msg_text"],
    msgDate: json["msg_date"],
    msgTime: json["msg_time"],
    msgIsRead: json["msg_isread"],
  );

  Map<String, dynamic> toJson() => {
    "msg_id": msgId,
    "sender_id": senderId,
    "receiver_id": receiverId,
    "msg_text": msgText,
    "msg_date": msgDate,
    "msg_time": msgTime,
    "msg_isread": msgIsRead,
  };
}
