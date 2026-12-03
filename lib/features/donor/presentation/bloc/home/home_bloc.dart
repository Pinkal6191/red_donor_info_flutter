import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:red_donor_info_flutter/features/donor/domain/repositories/donor_repository.dart';
import 'home_event.dart';
import 'home_state.dart';
import 'package:geolocator/geolocator.dart';
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final DonorRepository apiService;

  HomeBloc(this.apiService) : super(HomeInitial()) {
    on<FetchNearbyDonors>(_onFetchNearbyDonors);
    on<LoadCurrentLocation>(_onLoadCurrentLocation);
  }

  Future<void> _onFetchNearbyDonors(
      FetchNearbyDonors event, Emitter<HomeState> emit) async {
    emit(HomeLoading());

    try {
      final result = await apiService.getDonorList(
        latitude: event.latitude,
        longitude: event.longitude,
      );

      if (result != null && result.donordata != null && result.donordata!.isNotEmpty) {
        emit(HomeLoaded(result.donordata!));
      } else {
        emit(HomeError(result?.message ?? 'No donors found.'));
      }
    } catch (e) {
      emit(HomeError('Failed to load donors: ${e.toString()}'));
    }
  }


  Future<void> _onLoadCurrentLocation(
      LoadCurrentLocation event, Emitter<HomeState> emit) async {
    emit(HomeLoading());

    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        emit(HomeError("Location services are disabled."));
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied ||
            permission == LocationPermission.deniedForever) {
          emit(HomeError("Location permissions are denied"));
          return;
        }
      }

      final position = await Geolocator.getCurrentPosition();
      emit(LocationLoaded(
        latitude: position.latitude,
        longitude: position.longitude,
      ));
    } catch (e) {
      emit(HomeError("Failed to get location: ${e.toString()}"));
    }
  }
}