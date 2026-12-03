import 'dart:io';
import 'package:equatable/equatable.dart';

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object?> get props => [];
}

class UpdateProfileSubmitted extends ProfileEvent {
  final String donorId;
  final String name;
  final String city;
  final String email;
  final String gender;
  final String mobile;
  final String age;
  final String bloodGroup;
  final String address;
  final String dob;
  final String pimgUrl;

  const UpdateProfileSubmitted({
    required this.donorId,
    required this.name,
    required this.city,
    required this.email,
    required this.gender,
    required this.mobile,
    required this.age,
    required this.bloodGroup,
    required this.address,
    required this.dob,
    required this.pimgUrl,
  });

  @override
  List<Object?> get props => [
    donorId, name, city, email, gender, mobile, age, bloodGroup, address, dob, pimgUrl
  ];
}

class ChangePasswordSubmitted extends ProfileEvent {
  final String donorId;
  final String oldPassword;
  final String newPassword;

  const ChangePasswordSubmitted({
    required this.donorId,
    required this.oldPassword,
    required this.newPassword,
  });

  @override
  List<Object?> get props => [donorId, oldPassword, newPassword];
}

class UploadProfileImageRequested extends ProfileEvent {
  final String donorId;
  final File imageFile;

  const UploadProfileImageRequested({
    required this.donorId,
    required this.imageFile,
  });

  @override
  List<Object?> get props => [donorId, imageFile];
}
