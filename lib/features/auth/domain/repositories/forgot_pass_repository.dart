import 'dart:convert';

import 'package:red_donor_info_flutter/core/network/api_endpoints.dart';
import 'package:red_donor_info_flutter/core/network/base_service.dart';
import 'package:red_donor_info_flutter/core/data/models/base_response_model.dart';

class Forgot_pass_Repository with BaseService{
  Future<BaseResponse?> forgotPassword(String email) async {
    var baseResponse = BaseResponse();

    await apiRequest(
      url: ApiEndpoints.forgotPasswordUrl, // <-- make sure this is correct
      method: ApiMethod.post,
      onSuccess: (response) {
        final decodedData = jsonDecode(response);
        baseResponse = BaseResponse.fromJson(decodedData);
        return;
      },
      onError: (error) {
        print('Forgot Password error: $error');
      },
      queries: {
        "donor_email": email, // <-- match your backend parameter
      },
    );

    return baseResponse;
  }

}
