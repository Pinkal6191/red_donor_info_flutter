import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:red_donor_info_flutter/features/auth/presentation/bloc/splash/splash_bloc.dart';
import 'package:red_donor_info_flutter/features/auth/presentation/bloc/splash/splash_event.dart';
import 'package:red_donor_info_flutter/features/auth/presentation/bloc/splash/splash_state.dart';
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final storage = FlutterSecureStorage();  // Secure Storage instance

    return BlocProvider(
      create: (_) => SplashBloc()..add(StartSplash()),
      child: BlocListener<SplashBloc, SplashState>(
        listener: (context, state) {
          if (state is SplashFinished) {
            Navigator.pushReplacementNamed(context, '/home');
          }
        },
        child: Scaffold(
          backgroundColor: Colors.red,
          body: Center(
            child: FutureBuilder<String?>(
              future: storage.read(key: 'access_token'), // Check if token exists
              builder: (context, snapshot) {
                // If token is still being checked, show the splash screen UI
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Image(
                        image: AssetImage('assets/images/splash_logo.png'),
                        width: 150,
                        height: 150,
                      ),
                      SizedBox(height: 24),
                      SpinKitPumpingHeart(
                        color: Colors.white,
                        size: 50.0,
                      ),
                    ],
                  );
                }

                // If token exists, go to HomeScreen
                // if (snapshot.hasData && snapshot.data != null) {
                //   // You can add a small delay before navigating
                //   Future.delayed(const Duration(seconds: 2), () {
                //     Navigator.pushReplacementNamed(context, '/home');
                //   });
                // } else {
                //   // If no token, navigate to LoginScreen
                //   Future.delayed(const Duration(seconds: 2), () {
                //     Navigator.pushReplacementNamed(context, '/login');
                //   });
                // }

                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Image(
                      image: AssetImage('assets/images/splash_logo.png'),
                      width: 150,
                      height: 150,
                    ),
                    SizedBox(height: 24),
                    SpinKitPumpingHeart(
                      color: Colors.white,
                      size: 50.0,
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
