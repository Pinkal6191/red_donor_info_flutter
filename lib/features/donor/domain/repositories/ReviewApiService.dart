
import 'dart:convert';

import 'package:red_donor_info_flutter/core/network/api_endpoints.dart';
import 'package:red_donor_info_flutter/core/network/base_service.dart';
import 'package:red_donor_info_flutter/core/data/models/base_response_model.dart';

class ReviewApiService with BaseService {
  Future<BaseResponse?> submitReview(
      String donorId,
      String reviewerId,
      String rating,
      String reviewTitle,
      String reviewContent,
      String reviewDateTime,
      ) async {
    var baseResponse = BaseResponse();
    await apiRequest(
      url: ApiEndpoints.donorReviewAddUrl,
      method: ApiMethod.post,
      onSuccess: (response) {
        final decodeData = jsonDecode(response);
        baseResponse = BaseResponse.fromJson(decodeData);
        return;
      },
      onError: (error) {
        print(error);
      },
      queries: {
        "donor_id": donorId,
        "reviewer_id": reviewerId,
        "r_rating": rating,
        "review_title": reviewTitle,
        "review_content": reviewContent,
        "review_datetime": reviewDateTime,
      },
    );
    return baseResponse;
  }
}

