import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:red_donor_info_flutter/features/auth/domain/repositories/signup_api_service.dart';
import 'signup_event.dart';
import 'signup_state.dart';

class SignupBloc extends Bloc<SignupEvent, SignupState> {
  final SignupApiService apiService;

  SignupBloc(this.apiService) : super(SignupInitial()) {
    on<SignupSubmitted>(_onSignupSubmitted);
  }

  Future<void> _onSignupSubmitted(
      SignupSubmitted event, Emitter<SignupState> emit) async {
    emit(SignupLoading());
    try {
      final result = await apiService.signupUser(
          event.name,
          event.city,
          event.email,
          event.age,
          event.gender,
          event.bloodGroup,
          event.password,
          event.phone,
          event.latitude,
          event.longitude,
          event.address,
          event.dob,
          event.signupDateTime);

      if (result != null) {
        emit(SignupSuccess(result));
      } else {
        emit(SignupFailure('Signup failed: No data returned from server.'));
      }
    } catch (e, stackTrace) {
      // Log the error and stack trace if needed
      print('Signup Error: $e');
      print(stackTrace);

      emit(SignupFailure('Signup failed: ${e.toString()}'));
    }
  }
}
