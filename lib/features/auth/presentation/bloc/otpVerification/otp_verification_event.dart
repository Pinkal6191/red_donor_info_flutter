abstract class OtpVerificationEvent {}

class OtpCodeChanged extends OtpVerificationEvent {
  final String code;

  OtpCodeChanged(this.code);
}

class VerifyOtpSubmitted extends OtpVerificationEvent {
  final String email;
  final String otpCode;

  VerifyOtpSubmitted({
    required this.email,
    required this.otpCode,
  });
}

class ResendOtp extends OtpVerificationEvent {
  final String email;

  ResendOtp({required this.email});
}
