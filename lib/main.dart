import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:red_donor_info_flutter/features/donor/data/models/donor_model.dart';
import 'package:red_donor_info_flutter/features/donor/domain/repositories/donor_repository.dart';

import 'package:red_donor_info_flutter/core/util/user_cubit.dart';
import 'package:red_donor_info_flutter/features/auth/domain/repositories/login_api_service.dart';
import 'package:red_donor_info_flutter/features/auth/presentation/bloc/login/login_bloc.dart';
import 'package:red_donor_info_flutter/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:red_donor_info_flutter/features/auth/presentation/screens/login_screen.dart';
import 'package:red_donor_info_flutter/features/auth/presentation/screens/signup_screen.dart';
import 'package:red_donor_info_flutter/features/auth/presentation/screens/splash_screen.dart';
import 'package:red_donor_info_flutter/features/donor/presentation/screens/FilterScreen.dart';
import 'package:red_donor_info_flutter/features/donor/presentation/screens/home_screen.dart';
import 'package:red_donor_info_flutter/features/profile/presentation/screens/edit_profile_screen.dart';
import 'package:red_donor_info_flutter/features/profile/presentation/screens/change_password_screen.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:red_donor_info_flutter/core/services/notification_service.dart';
import 'package:red_donor_info_flutter/features/auth/data/models/login_response_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp();
    await NotificationService().initialize();
  } catch (e) {
    debugPrint("Firebase initialization failed: $e");
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<UserCubit>(
      create: (context) => UserCubit()..loadUser(),
      child: BlocBuilder<UserCubit, Userdatum?>(
        builder: (context, user) {
          return BlocProvider<LoginBloc>(
            create: (context) => LoginBloc(LoginApiService(), context.read<UserCubit>()),
            child: MaterialApp(
              debugShowCheckedModeBanner: false,
              initialRoute: '/',
              routes: {
                '/': (_) => const SplashScreen(),
                '/login': (_) => const LoginScreen(),
                '/signup': (_) => SignUpScreen(),
                '/home': (_) => const HomeScreen(),
                '/forgot_password': (_) => ForgotPasswordScreen(),
                '/filter': (context) => const FilterScreen(),
                '/edit_profile': (context) => const EditProfileScreen(),
                '/change_password': (context) => const ChangePasswordScreen(),
              },
            ),
          );
        },
      ),
    );
  }
}