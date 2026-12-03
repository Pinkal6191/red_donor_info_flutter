import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:google_maps_cluster_manager/google_maps_cluster_manager.dart';

class LocationModel with ClusterItem {
  final double latitude;
  final double longitude;
  final String name;

  LocationModel(this.latitude, this.longitude, this.name);

  @override
  LatLng get location => LatLng(latitude, longitude);
}