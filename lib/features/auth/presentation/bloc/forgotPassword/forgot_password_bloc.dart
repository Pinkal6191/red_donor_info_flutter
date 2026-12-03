import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:red_donor_info_flutter/features/auth/domain/repositories/forgot_pass_repository.dart';
import 'forgot_password_event.dart';
import 'forgot_password_state.dart';

class ForgotPasswordBloc extends Bloc<ForgotPasswordEvent, ForgotPasswordState> {
  final Forgot_pass_Repository authRepository;

  ForgotPasswordBloc(this.authRepository) : super(ForgotPasswordInitial()) {
    on<SubmitForgotPassword>((event, emit) async {
      emit(ForgotPasswordLoading());
      try {
        await authRepository.forgotPassword(event.email);
        emit(ForgotPasswordSuccess());
      } catch (e) {
        emit(ForgotPasswordFailure(e.toString()));
      }
    });
  }
}
