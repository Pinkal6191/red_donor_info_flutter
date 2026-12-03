import 'package:red_donor_info_flutter/core/data/models/base_response_model.dart';

abstract class OtpVerificationState {}

class OtpInitial extends OtpVerificationState {}

class OtpLoading extends OtpVerificationState {}

class OtpVerified extends OtpVerificationState {
  final BaseResponse baseResponse;

  OtpVerified(this.baseResponse);
}

class OtpError extends OtpVerificationState {
  final String error;

  OtpError(this.error);
}
