// home_event.dart

import 'package:equatable/equatable.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();
}

class FetchNearbyDonors extends HomeEvent {
  final String latitude;
  final String longitude;

  const FetchNearbyDonors({required this.latitude, required this.longitude});

  @override
  List<Object?> get props => [latitude, longitude];
}

class LoadCurrentLocation extends HomeEvent {
  const LoadCurrentLocation();

  @override
  List<Object?> get props => [];
}