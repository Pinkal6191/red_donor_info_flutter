// To parse this JSON data, do
//
//     final loginResponse = loginResponseFromJson(jsonString);

import 'dart:convert';

LoginResponse loginResponseFromJson(String str) => LoginResponse.fromJson(json.decode(str));

String loginResponseToJson(LoginResponse data) => json.encode(data.toJson());

class LoginResponse {
  List<Userdatum>? userdata;
  int? success;
  String? message;

  LoginResponse({
    this.userdata,
    this.success,
    this.message,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) => LoginResponse(
    userdata: json["userdata"] == null ? [] : List<Userdatum>.from(json["userdata"]!.map((x) => Userdatum.fromJson(x))),
    success: json["success"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "userdata": userdata == null ? [] : List<dynamic>.from(userdata!.map((x) => x.toJson())),
    "success": success,
    "message": message,
  };
}

class Userdatum {
  String? donorId;
  String? donorName;
  String? donorCity;
  String? donorMobileno;
  String? donorProfilePic;
  String? donorDob;
  String? donorAge;
  String? donorGender;
  String? donorBloodGroup;
  String? donorLatitude;
  String? donorLongitude;
  String? donorAddress;
  String? donorEmail;
  String? donorPswd;
  String? signupDatetime;
  String? signupVerificationcode;
  String? frgtPswdRqst;
  String? token;
  String? donorStatus;

  Userdatum({
    this.donorId,
    this.donorName,
    this.donorCity,
    this.donorMobileno,
    this.donorProfilePic,
    this.donorDob,
    this.donorAge,
    this.donorGender,
    this.donorBloodGroup,
    this.donorLatitude,
    this.donorLongitude,
    this.donorAddress,
    this.donorEmail,
    this.donorPswd,
    this.signupDatetime,
    this.signupVerificationcode,
    this.frgtPswdRqst,
    this.token,
    this.donorStatus,
  });

  factory Userdatum.fromJson(Map<String, dynamic> json) => Userdatum(
    donorId: json["donor_id"],
    donorName: json["donor_name"],
    donorCity: json["donor_city"],
    donorMobileno: json["donor_mobileno"],
    donorProfilePic: json["donor_profile_pic"],
    donorDob: json["donor_dob"],
    donorAge: json["donor_age"],
    donorGender: json["donor_gender"],
    donorBloodGroup: json["donor_blood_group"],
    donorLatitude: json["donor_latitude"],
    donorLongitude: json["donor_longitude"],
    donorAddress: json["donor_address"],
    donorEmail: json["donor_email"],
    donorPswd: json["donor_pswd"],
    signupDatetime: json["signup_datetime"],
    signupVerificationcode: json["signup_verificationcode"],
    frgtPswdRqst: json["frgt_pswd_rqst"],
    token: json["token"],
    donorStatus: json["donor_status"],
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
    "donor_latitude": donorLatitude,
    "donor_longitude": donorLongitude,
    "donor_address": donorAddress,
    "donor_email": donorEmail,
    "donor_pswd": donorPswd,
    "signup_datetime": signupDatetime,
    "signup_verificationcode": signupVerificationcode,
    "frgt_pswd_rqst": frgtPswdRqst,
    "token": token,
    "donor_status": donorStatus,
  };
}
