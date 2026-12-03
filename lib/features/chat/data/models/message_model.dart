import 'dart:convert';

MessageResponse messageResponseFromJson(String str) =>
    MessageResponse.fromJson(json.decode(str));

String messageResponseToJson(MessageResponse data) =>
    json.encode(data.toJson());

class MessageResponse {
  List<MessageModel>? msgdonorlist;
  int? success;
  String? message;

  MessageResponse({
    this.msgdonorlist,
    this.success,
    this.message,
  });

  factory MessageResponse.fromJson(Map<String, dynamic> json) => MessageResponse(
    msgdonorlist: json["msgdonorlist"] == null
        ? []
        : List<MessageModel>.from(
        json["msgdonorlist"].map((x) => MessageModel.fromJson(x))),
    success: json["success"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "msgdonorlist": msgdonorlist == null
        ? []
        : List<dynamic>.from(msgdonorlist!.map((x) => x.toJson())),
    "success": success,
    "message": message,
  };
}

class MessageModel {
  String? donorId;
  String? donorName;
  String? donorCity;
  String? donorMobileno;
  String? donorProfilePic;
  String? donorDob;
  String? donorAge;
  String? donorGender;
  String? donorBloodGroup;
  String? msgText;
  String? msgDate;
  String? msgTime;
  String? msgIsRead;

  MessageModel({
    this.donorId,
    this.donorName,
    this.donorCity,
    this.donorMobileno,
    this.donorProfilePic,
    this.donorDob,
    this.donorAge,
    this.donorGender,
    this.donorBloodGroup,
    this.msgText,
    this.msgDate,
    this.msgTime,
    this.msgIsRead,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) => MessageModel(
    donorId: json["donor_id"],
    donorName: json["donor_name"],
    donorCity: json["donor_city"],
    donorMobileno: json["donor_mobileno"],
    donorProfilePic: json["donor_profile_pic"],
    donorDob: json["donor_dob"],
    donorAge: json["donor_age"],
    donorGender: json["donor_gender"],
    donorBloodGroup: json["donor_blood_group"],
    msgText: json["msg_text"],
    msgDate: json["msg_date"],
    msgTime: json["msg_time"],
    msgIsRead: json["msg_isread"],
  );

  Map<String, dynamic> toJson() => {
    "donor_id": donorId,
    "donor_name": donorName,
    "donor_city": donorCity,
    "donor_mobileno": donorMobileno,
    "donor_profile_pic": donorProfilePic,
    "donor_dob": donorDob,
    "donor_age": donorAge,
    "donor_gender": donorGender,
    "donor_blood_group": donorBloodGroup,
    "msg_text": msgText,
    "msg_date": msgDate,
    "msg_time": msgTime,
    "msg_isread": msgIsRead,
  };
}
