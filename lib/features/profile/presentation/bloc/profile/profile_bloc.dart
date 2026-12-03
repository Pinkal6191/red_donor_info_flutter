import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:red_donor_info_flutter/features/profile/domain/repositories/profile_repository.dart';
import 'package:red_donor_info_flutter/core/util/user_cubit.dart';
import 'profile_event.dart';
import 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ProfileRepository repository;
  final UserCubit userCubit;

  ProfileBloc(this.repository, this.userCubit) : super(ProfileInitial()) {
    on<UpdateProfileSubmitted>(_onUpdateProfileSubmitted);
    on<ChangePasswordSubmitted>(_onChangePasswordSubmitted);
    on<UploadProfileImageRequested>(_onUploadProfileImageRequested);
  }

  Future<void> _onUpdateProfileSubmitted(
      UpdateProfileSubmitted event, Emitter<ProfileState> emit) async {
    emit(ProfileLoading());
    try {
      final response = await repository.updateProfile(
        donorId: event.donorId,
        name: event.name,
        city: event.city,
        email: event.email,
        gender: event.gender,
        mobile: event.mobile,
        age: event.age,
        bloodGroup: event.bloodGroup,
        address: event.address,
        dob: event.dob,
        pimgUrl: event.pimgUrl,
      );

      if (response.success == 1 && response.userdata != null && response.userdata!.isNotEmpty) {
        userCubit.setUser(response.userdata![0]);
        emit(ProfileUpdateSuccess(response));
      } else {
        emit(ProfileError(response.message ?? "Failed to update profile"));
      }
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }

  Future<void> _onChangePasswordSubmitted(
      ChangePasswordSubmitted event, Emitter<ProfileState> emit) async {
    emit(ProfileLoading());
    try {
      final response = await repository.changePassword(
        donorId: event.donorId,
        oldPassword: event.oldPassword,
        newPassword: event.newPassword,
      );

      if (response.success == 1) {
        emit(ChangePasswordSuccess(response.message ?? "Password changed successfully"));
      } else {
        emit(ProfileError(response.message ?? "Failed to change password"));
      }
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }

  Future<void> _onUploadProfileImageRequested(
      UploadProfileImageRequested event, Emitter<ProfileState> emit) async {
    emit(ProfileLoading());
    try {
      final response = await repository.uploadProfileImage(event.donorId, event.imageFile);
      if (response.success == 1) {
        emit(ProfileImageUploadSuccess(response.pimgUrl ?? ""));
      } else {
        emit(ProfileError(response.message ?? "Failed to upload image"));
      }
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }
}
