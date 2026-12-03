import 'dart:convert';
import 'package:red_donor_info_flutter/core/network/api_endpoints.dart';
import 'package:red_donor_info_flutter/core/network/base_service.dart';
import 'package:red_donor_info_flutter/core/data/models/base_response_model.dart';

class SignupApiService with BaseService {
Future<BaseResponse?> signupUser(String name,
     String city,
     String email,
     String age,
     String gender,
     String bloodGroup,
     String password,
     String phone,
     String latitude,
     String longitude,
     String address,
     String dob,
     String signupDateTime,) async {
  var baseResponse = BaseResponse();
  await apiRequest(
    url: ApiEndpoints.signUpUrl,
    method: ApiMethod.post,
    onSuccess: (response) {
      final decodeData= jsonDecode(response);
      baseResponse= BaseResponse.fromJson(decodeData);
      return;
    },
    onError: (error) {
      print(error);
    },
    queries: {
      "donor_name": name,
      "donor_city": city,
      "donor_email": email,
      "donor_age": age,
      "donor_gender": gender,
      "donor_blood_group": bloodGroup,
      "donor_pswd": password,
      "donor_mobileno": phone,
      "donor_latitude": latitude,
      "donor_longitude": longitude,
      "donor_address": address,
      "donor_dob": dob,
      "signup_datetime": signupDateTime,
    },
  );
  return baseResponse;
}
}

