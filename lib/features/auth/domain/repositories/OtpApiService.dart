import 'dart:convert';

import 'package:red_donor_info_flutter/core/network/api_endpoints.dart';
import 'package:red_donor_info_flutter/core/network/base_service.dart';
import 'package:red_donor_info_flutter/core/data/models/base_response_model.dart';

class OtpApiService with BaseService {
  Future<BaseResponse?> verifyOtp(String email, String otpCode) async {
    var baseResponse = BaseResponse();

    await apiRequest(
      url: ApiEndpoints.verifyOtpUrl,
      method: ApiMethod.post,
      onSuccess: (response) {
        final decodedData = jsonDecode(response);
        baseResponse = BaseResponse.fromJson(decodedData);
        return;
      },
      onError: (error) {
        print('Verify OTP error: $error');
      },
      queries: {
        "donor_email": email,
        "signup_verificationcode": otpCode,
      },
    );

    return baseResponse;
  }

  Future<BaseResponse?> resendOtp(String email) async {
    var baseResponse = BaseResponse();

    await apiRequest(
      url: ApiEndpoints.resendOtpUrl,
      method: ApiMethod.post,
      onSuccess: (response) {
        final decodedData = jsonDecode(response);
        baseResponse = BaseResponse.fromJson(decodedData);
        return;
      },
      onError: (error) {
        print('Resend OTP error: $error');
      },
      queries: {
        "donor_email": email,
      },
    );

    return baseResponse;
  }
}
