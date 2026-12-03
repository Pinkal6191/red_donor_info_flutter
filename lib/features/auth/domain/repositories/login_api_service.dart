import 'dart:convert';
import 'package:red_donor_info_flutter/core/network/base_service.dart';
import 'package:red_donor_info_flutter/features/auth/data/models/login_response_model.dart';
import 'package:red_donor_info_flutter/core/network/api_endpoints.dart';

class  LoginApiService with BaseService {
  Future<LoginResponse?> login(String email, String password) async {
    var baseResponse = LoginResponse();
    await apiRequest(
      url: ApiEndpoints.loginUrl,
      method: ApiMethod.post,
      onSuccess: (response) {
final decodeData= jsonDecode(response);
baseResponse= LoginResponse.fromJson(decodeData);

        return;
      },
      onError: (error) {
        print(error);
      },
      queries: {
        'donor_email': email,
        'donor_pswd': password,
      },
    );
    return baseResponse;
  }
}