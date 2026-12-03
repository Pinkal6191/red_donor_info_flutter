import 'package:red_donor_info_flutter/core/data/models/base_response_model.dart';

abstract class SignupState {}

class SignupInitial extends SignupState {}

class SignupLoading extends SignupState {}

class SignupSuccess extends SignupState {
  final BaseResponse baseResponse;

  SignupSuccess(this.baseResponse);
}

class SignupFailure extends SignupState {
  final String error;

  SignupFailure(this.error);
}
