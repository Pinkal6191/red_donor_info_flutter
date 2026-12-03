abstract class LoginEvent {}

class LoginSubmitted extends LoginEvent {
  final String mobile;
  final String password;

  LoginSubmitted({required this.mobile, required this.password});
}
