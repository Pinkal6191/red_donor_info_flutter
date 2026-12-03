import 'dart:convert';

DonorResponse donorResponseFromJson(String str) =>
    DonorResponse.fromJson(json.decode(str));

String donorResponseToJson(DonorResponse data) => json.encode(data.toJson());

class DonorResponse {
  List<Donor>? donordata;
  int? success;
  String? message;

  DonorResponse({
    this.donordata,
    this.success,
    this.message,
  });

  factory DonorResponse.fromJson(Map<String, dynamic> json) => DonorResponse(
    donordata: json["donordata"] == null
        ? []
        : List<Donor>.from(
        json["donordata"].map((x) => Donor.fromJson(x))),
    success: json["success"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "donordata": donordata == null
        ? []
        : List<dynamic>.from(donordata!.map((x) => x.toJson())),
    "success": success,
    "message": message,
  };
}

class Donor {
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
  String? donorStatus;
  String? distance; // in meters
  String? avgRating;
  String? totRating;
  String? totReview;

  Donor({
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
    this.donorStatus,
    this.distance,
    this.avgRating,
    this.totRating,
    this.totReview,
  });

  factory Donor.fromJson(Map<String, dynamic> json) => Donor(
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
    donorStatus: json["donor_status"],
    distance: json["distance"],
    avgRating: json["avg_rating"],
    totRating: json["tot_rating"],
    totReview: json["tot_review"],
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
    "donor_status": donorStatus,
    "distance": distance,
    "avg_rating": avgRating,
    "tot_rating": totRating,
    "tot_review": totReview,
  };
}
