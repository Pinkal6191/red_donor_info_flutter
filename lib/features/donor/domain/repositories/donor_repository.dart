import 'dart:convert';
import 'package:red_donor_info_flutter/core/network/api_endpoints.dart';
import 'package:red_donor_info_flutter/core/network/base_service.dart';
import 'package:red_donor_info_flutter/features/donor/data/models/donor_model.dart';
import 'package:red_donor_info_flutter/core/data/models/base_response_model.dart';

class DonorRepository with BaseService {
  Future<DonorResponse?> getDonorList({
    required String latitude,
    required String longitude,
  }) async {
    var baseResponse = DonorResponse();

    await apiRequest(
      url: ApiEndpoints.donorListUrl,
      method: ApiMethod.post,
      onSuccess: (response) {
        final decodeData = jsonDecode(response);
        baseResponse = DonorResponse.fromJson(decodeData);
        return;
      },
      onError: (error) {
        print('Error fetching donors: $error');
      },
      queries: {
        'user_clat': latitude,
        'user_clong': longitude,
      },
    );

    return baseResponse;
  }

  Future<BaseResponse> submitComplaint({
    required String complainantId,
    required String complainedOfId,
    required String title,
    required String desc,
    required String datetime,
  }) async {
    var baseResponse = BaseResponse();
    await apiRequest(
      url: ApiEndpoints.donorComplaintAddUrl,
      method: ApiMethod.post,
      onSuccess: (response) {
        final decodeData = jsonDecode(response);
        baseResponse = BaseResponse.fromJson(decodeData);
      },
      onError: (error) {
        print(error);
      },
      queries: {
        "cmpt_by_donor_id": complainantId,
        "cmpt_of_donor_id": complainedOfId,
        "cmpt_title": title,
        "cmpt_desc": desc,
        "cmpt_datetime": datetime,
      },
    );
    return baseResponse;
  }
}
