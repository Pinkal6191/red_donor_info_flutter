import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:red_donor_info_flutter/features/auth/domain/repositories/OtpApiService.dart';
import 'otp_verification_event.dart';
import 'otp_verification_state.dart';

class OtpVerificationBloc extends Bloc<OtpVerificationEvent, OtpVerificationState> {
  final OtpApiService apiService;

  OtpVerificationBloc(this.apiService) : super(OtpInitial()) {
    on<OtpCodeChanged>(_onOtpCodeChanged);
    on<VerifyOtpSubmitted>(_onVerifyOtpSubmitted);
    on<ResendOtp>(_onResendOtp);
  }

  String _enteredCode = '';

  void _onOtpCodeChanged(OtpCodeChanged event, Emitter<OtpVerificationState> emit) {
    _enteredCode = event.code;
  }

  Future<void> _onVerifyOtpSubmitted(
      VerifyOtpSubmitted event, Emitter<OtpVerificationState> emit) async {
    emit(OtpLoading());
    try {
      final result = await apiService.verifyOtp(event.email, _enteredCode);
      if (result != null) {
        emit(OtpVerified(result));
      } else {
        emit(OtpError('Invalid OTP code'));
      }
    } catch (e, stackTrace) {
      print('OTP Verification Error: $e');
      print(stackTrace);
      emit(OtpError('Verification failed: ${e.toString()}'));
    }
  }

  Future<void> _onResendOtp(ResendOtp event, Emitter<OtpVerificationState> emit) async {
    emit(OtpLoading());
    try {
      await apiService.resendOtp(event.email);
      emit(OtpInitial());
    } catch (e, stackTrace) {
      print('Resend OTP Error: $e');
      print(stackTrace);
      emit(OtpError('Resending OTP failed: ${e.toString()}'));
    }
  }
}
