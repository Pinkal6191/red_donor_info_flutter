import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:red_donor_info_flutter/features/auth/domain/repositories/OtpApiService.dart';
import 'package:red_donor_info_flutter/features/auth/presentation/bloc/otpVerification/otp_verification_bloc.dart';
import 'package:red_donor_info_flutter/features/auth/presentation/bloc/otpVerification/otp_verification_event.dart';
import 'package:red_donor_info_flutter/features/auth/presentation/bloc/otpVerification/otp_verification_state.dart';

class VerifyEmailScreen extends StatelessWidget {
  VerifyEmailScreen({super.key});
  TextEditingController controller = TextEditingController();
  final codeCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;
    final String email = (args?['email'] ?? '') as String;
    return BlocProvider(
      create: (_) => OtpVerificationBloc(OtpApiService()),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.red,
          leading: BackButton(color: Colors.white),
          title: Text('',
              style: TextStyle(color: Colors.white)),
        ),
        body: BlocConsumer<OtpVerificationBloc, OtpVerificationState>(
          listener: (context, state) {
            if (state is OtpVerified) {
              ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.baseResponse.message??'OTP Verified Successfully!')));
              Navigator.pushReplacementNamed(context, '/login');
            } else if (state is OtpError) {
              ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.error)));
            }
          },
          builder: (context, state) {
            final bloc = BlocProvider.of<OtpVerificationBloc>(context);

            return Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Verify your email",
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text("We sent OTP code to your email",
                      style: TextStyle(color: Colors.grey)),
                  SizedBox(height: 32),
                  TextField(
                    controller: codeCtrl,
                    decoration: InputDecoration(
                      hintText: "Enter your code",
                      border: UnderlineInputBorder(),
                    ),
                    onChanged: (code) {
                      bloc.add(OtpCodeChanged(codeCtrl.text));
                    },
                  ),
                  SizedBox(height: 12),
                  Text(
                    "$email is your email.",
                    style: TextStyle(color: Colors.grey),
                  ),
                  SizedBox(height: 8),
                  GestureDetector(
                    onTap: () => bloc.add(ResendOtp(email: email)),
                    child: Text(
                      "Resend Code",
                      style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                    ),
                  ),
                  Spacer(),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                      ),
                      onPressed: () {
                        bloc.add(VerifyOtpSubmitted(
                          email: email,
                          otpCode: codeCtrl.text,
                        ));
                      },
                      child: state is OtpLoading
                          ? CircularProgressIndicator(color: Colors.white)
                          : Text("VERIFY", style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
