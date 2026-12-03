import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:red_donor_info_flutter/core/util/user_cubit.dart';
import 'package:red_donor_info_flutter/features/auth/data/models/login_response_model.dart';
import 'package:red_donor_info_flutter/features/auth/domain/repositories/login_api_service.dart';
import 'package:red_donor_info_flutter/core/services/notification_service.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginApiService apiService;
  final FlutterSecureStorage _storage = FlutterSecureStorage(); // Initialize secure storage
  final UserCubit userCubit;
  final NotificationService _notificationService = NotificationService();

  LoginBloc(this.apiService, this.userCubit) : super(LoginInitial()) {
    on<LoginSubmitted>(_onLoginSubmitted);
  }

  Future<void> _onLoginSubmitted(
      LoginSubmitted event, Emitter<LoginState> emit) async {
    emit(LoginLoading());
    try {
      final result = await apiService.login(event.mobile, event.password);

      if (result != null && result.userdata != null && result.userdata!.isNotEmpty) {
        final user = result.userdata![0];
        // Save the token securely
        await _storage.write(key: 'access_token', value: user.token);
        // Save user locally in SharedPreferences
        userCubit.setUser(user);
        
        // Upload FCM token for notifications
        await _notificationService.uploadToken(user.donorId.toString());

        emit(LoginSuccess(result));
      } else {
        emit(LoginFailure('Login failed: No data returned from server.'));
      }
    } catch (e, stackTrace) {
      print('Login Error: $e');
      print(stackTrace);
      emit(LoginFailure('Login failed: ${e.toString()}'));
    }
  }
}
