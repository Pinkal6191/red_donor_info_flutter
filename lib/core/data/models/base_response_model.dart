import 'dart:convert';

BaseResponse baseResponseFromJson(String str) => BaseResponse.fromJson(json.decode(str));

String BaseResponseToJson(BaseResponse data) => json.encode(data.toJson());

class BaseResponse {
  int? success;
  String? message;

  BaseResponse({
    this.success,
    this.message,
  });

  factory BaseResponse.fromJson(Map<String, dynamic> json) => BaseResponse(
    success: json["success"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
  };
}

