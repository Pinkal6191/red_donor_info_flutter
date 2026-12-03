import 'package:red_donor_info_flutter/features/donor/data/models/donor_model.dart';

abstract class FilterState {}

class FilterInitial extends FilterState {}

class FilterLoading extends FilterState {}

class FilterLoaded extends FilterState {
  final List<Donor> donors;

  FilterLoaded(this.donors);
}

class FilterError extends FilterState {
  final String message;

  FilterError(this.message);
}