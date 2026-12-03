abstract class SignupEvent {}

class SignupSubmitted extends SignupEvent {
  // final Map<String, dynamic> data;
  final String name;
  final String city;
  final String email;
  final String age;
  final String gender;
  final String bloodGroup;
  final String password;
  final String phone;
  final String latitude;
  final String longitude;
  final String address;
  final String dob;
  final String signupDateTime;

  SignupSubmitted({
    required this.name,
    required this.city,
    required this.email,
    required this.age,
    required this.gender,
    required this.bloodGroup,
    required this.password,
    required this.phone,
    required this.latitude,
    required this.longitude,
    required this.address,
    required this.dob,
    required this.signupDateTime,
  });
}
