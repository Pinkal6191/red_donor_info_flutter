import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:red_donor_info_flutter/features/donor/domain/repositories/ReviewApiService.dart';
import 'ReviewEvent.dart';
import 'ReviewState.dart';

class ReviewBloc extends Bloc<ReviewEvent, ReviewState> {
  final ReviewApiService apiService;

  ReviewBloc(this.apiService) : super(ReviewInitial()) {
    on<ReviewSubmitted>(_onReviewSubmitted);
  }

  Future<void> _onReviewSubmitted(
      ReviewSubmitted event, Emitter<ReviewState> emit) async {
    emit(ReviewLoading());
    try {
      final result = await apiService.submitReview(
        event.donorId,
        event.reviewerId,
        event.rating,
        event.reviewTitle,
        event.reviewContent,
        event.reviewDateTime,
      );

      if (result != null) {
        emit(ReviewSuccess(result));
      } else {
        emit(ReviewFailure('Review failed: No response from server.'));
      }
    } catch (e, stackTrace) {
      print('Review Error: $e');
      print(stackTrace);
      emit(ReviewFailure('Review failed: ${e.toString()}'));
    }
  }
}
