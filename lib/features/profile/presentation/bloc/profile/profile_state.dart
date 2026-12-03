import 'package:equatable/equatable.dart';
import 'package:red_donor_info_flutter/features/auth/data/models/login_response_model.dart';

abstract class ProfileState extends Equatable {
  const ProfileState();

  @override
  List<Object?> get props => [];
}

class ProfileInitial extends ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileUpdateSuccess extends ProfileState {
  final LoginResponse response;

  const ProfileUpdateSuccess(this.response);

  @override
  List<Object?> get props => [response];
}

class ChangePasswordSuccess extends ProfileState {
  final String message;

  const ChangePasswordSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

class ProfileImageUploadSuccess extends ProfileState {
  final String pimgUrl;

  const ProfileImageUploadSuccess(this.pimgUrl);

  @override
  List<Object?> get props => [pimgUrl];
}

class ProfileError extends ProfileState {
  final String error;

  const ProfileError(this.error);

  @override
  List<Object?> get props => [error];
}
