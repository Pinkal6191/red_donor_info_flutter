// home_state.dart

import 'package:equatable/equatable.dart';
import 'package:red_donor_info_flutter/features/donor/data/models/donor_model.dart';

abstract class HomeState extends Equatable {
   const HomeState();
}

class HomeInitial extends HomeState {
  @override
  List<Object> get props => [];
}

class HomeLoading extends HomeState {
  @override
  List<Object> get props => [];
}

class HomeLoaded extends HomeState {
  final List<Donor> donors;

   const HomeLoaded(this.donors);

  @override
  List<Object> get props => [donors];
}

class HomeError extends HomeState {
  final String message;

   const HomeError(this.message);

  @override
  List<Object> get props => [message];
}

class LocationLoaded extends HomeState {
  final double latitude;
  final double longitude;

  const LocationLoaded({required this.latitude, required this.longitude});

  @override
  List<Object> get props => [latitude, longitude];
}