
// review_state.dart
import 'package:red_donor_info_flutter/core/data/models/base_response_model.dart';

abstract class ReviewState {}

class ReviewInitial extends ReviewState {}

class ReviewLoading extends ReviewState {}

class ReviewSuccess extends ReviewState {
  final BaseResponse baseResponse;

  ReviewSuccess(this.baseResponse);
}

class ReviewFailure extends ReviewState {
  final String error;

  ReviewFailure(this.error);
}

