import 'package:flutter/cupertino.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:google_maps_cluster_manager/google_maps_cluster_manager.dart'as cluster_manager;

import 'package:red_donor_info_flutter/features/donor/data/models/location_model.dart';

class MapHelper {
  static Future<Marker> buildMarker(cluster_manager.Cluster<LocationModel> cluster) async {
    return Marker(
      markerId: MarkerId(cluster.getId()),
      position: cluster.location,
      infoWindow: InfoWindow(
        title: cluster.isMultiple ? "${cluster.count} Locations" : cluster.items.first.name,
      ),
      icon: await BitmapDescriptor.fromAssetImage(
        const ImageConfiguration(size: Size(48, 48)),
        'assets/redonor_pin.png', // Custom red donor logo pin
      ),
    );
  }
}
