import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:red_donor_info_flutter/core/network/api_endpoints.dart';
import 'package:red_donor_info_flutter/core/network/base_service.dart';
import 'package:red_donor_info_flutter/features/auth/data/models/login_response_model.dart';
import 'package:red_donor_info_flutter/core/data/models/base_response_model.dart';
import 'package:red_donor_info_flutter/features/profile/data/models/upload_image_response.dart';

class ProfileRepository with BaseService {
  Future<LoginResponse> updateProfile({
    required String donorId,
    required String name,
    required String city,
    required String email,
    required String gender,
    required String mobile,
    required String age,
    required String bloodGroup,
    required String address,
    required String dob,
    required String pimgUrl,
  }) async {
    var responseModel = LoginResponse();
    await apiRequest(
      url: ApiEndpoints.editDonorProfileUrl,
      method: ApiMethod.post,
      onSuccess: (response) {
        final decoded = jsonDecode(response);
        responseModel = LoginResponse.fromJson(decoded);
      },
      onError: (error) {
        print(error);
      },
      queries: {
        "donor_id": donorId,
        "donor_name": name,
        "donor_city": city,
        "donor_email": email,
        "donor_gender": gender,
        "donor_mobileno": mobile,
        "donor_age": age,
        "donor_blood_group": bloodGroup,
        "donor_address": address,
        "donor_dob": dob,
        "pimgUrl": pimgUrl,
      },
    );
    return responseModel;
  }

  Future<BaseResponse> changePassword({
    required String donorId,
    required String oldPassword,
    required String newPassword,
  }) async {
    var responseModel = BaseResponse();
    await apiRequest(
      url: ApiEndpoints.changePasswordUrl,
      method: ApiMethod.post,
      onSuccess: (response) {
        final decoded = jsonDecode(response);
        responseModel = BaseResponse.fromJson(decoded);
      },
      onError: (error) {
        print(error);
      },
      queries: {
        "donor_id": donorId,
        "old_password": oldPassword,
        "new_password": newPassword,
      },
    );
    return responseModel;
  }

  Future<UploadImageResponse> uploadProfileImage(String donorId, File imageFile) async {
    final url = Uri.parse(ApiEndpoints.uploadDonorProfileImgUrl);
    final request = http.MultipartRequest('POST', url);
    request.fields['donor_id'] = donorId;
    request.files.add(await http.MultipartFile.fromPath('image', imageFile.path));

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200) {
      return UploadImageResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to upload image');
    }
  }

  Future<BaseResponse> signout(String donorId) async {
    var responseModel = BaseResponse();
    await apiRequest(
      url: ApiEndpoints.signoutDonorUrl,
      method: ApiMethod.post,
      onSuccess: (response) {
        final decoded = jsonDecode(response);
        responseModel = BaseResponse.fromJson(decoded);
      },
      onError: (error) {
        print(error);
      },
      queries: {
        "donor_id": donorId,
      },
    );
    return responseModel;
  }
}
