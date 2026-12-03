
import 'dart:convert';

import 'package:red_donor_info_flutter/core/network/api_endpoints.dart';
import 'package:red_donor_info_flutter/core/network/base_service.dart';
import 'package:red_donor_info_flutter/features/donor/data/models/donor_model.dart';

class filterDonorsRepository with BaseService {
  Future<List<Donor>> filterDonors({
    required String bloodGroup,
    required int minAge,
    required int maxAge,
    required String gender,
    required int distance,
    required String latitude,
    required String longitude,
  }) async {
    List<Donor> donors = [];

    await apiRequest(
      url: ApiEndpoints.donorListFilterUrl,
      method: ApiMethod.post,
      onSuccess: (response) {
        final decoded = jsonDecode(response);
        if (decoded['success'] == true && decoded['donordata'] != null) {
          donors = (decoded['donordata'] as List)
              .map((item) => Donor.fromJson(item))
              .toList();
        } else {
          throw decoded['message'] ?? 'Unknown error';
        }
      },
      onError: (error) {
        throw 'Filter API failed: $error';
      },
      queries: {
        "donor_blood_group": bloodGroup,
        "donor_min_age": minAge,
        "donor_max_age": maxAge,
        "donor_gender": gender,
        "donor_distance": distance,
        "user_clat": latitude,
        "user_clong": longitude,
      },
    );

    return donors;
  }
}