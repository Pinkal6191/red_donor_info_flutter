import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:red_donor_info_flutter/features/donor/domain/repositories/FilterDonorsRepository.dart';
import 'filter_event.dart';
import 'filter_state.dart';

class FilterBloc extends Bloc<FilterEvent, FilterState> {
  final filterDonorsRepository repository;

  FilterBloc(this.repository) : super(FilterInitial()) {
    on<ApplyFilter>(_onApplyFilter);
  }

  Future<void> _onApplyFilter(
      ApplyFilter event,
      Emitter<FilterState> emit,
      ) async {
    emit(FilterLoading());

    try {
      final donors = await repository.filterDonors(
        bloodGroup: event.bloodGroup,
        minAge: event.minAge,
        maxAge: event.maxAge,
        gender: event.gender,
        distance: event.distance,
        latitude: event.latitude,
        longitude: event.longitude,
      );

      emit(FilterLoaded(donors));
    } catch (e) {
      emit(FilterError(e.toString()));
    }
  }
}