import 'package:red_donor_info_flutter/features/donor/data/models/location_model.dart';

class LocationRepository {
  Future<List<LocationModel>> getLocations() async {
    return [
      LocationModel(22.567, 72.933, 'Location 1'),
      LocationModel(22.568, 72.934, 'Location 2'),
      LocationModel(22.569, 72.935, 'Location 3'),
    ];
  }
}