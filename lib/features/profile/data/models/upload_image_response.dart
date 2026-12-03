class UploadImageResponse {
  final int? success;
  final String? message;
  final String? pimgUrl;

  UploadImageResponse({
    this.success,
    this.message,
    this.pimgUrl,
  });

  factory UploadImageResponse.fromJson(Map<String, dynamic> json) => UploadImageResponse(
    success: json["success"],
    message: json["message"],
    pimgUrl: json["pimgUrl"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "pimgUrl": pimgUrl,
  };
}
