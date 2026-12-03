import 'package:flutter/material.dart';
  import 'package:flutter_bloc/flutter_bloc.dart';
  import 'package:flutter_spinkit/flutter_spinkit.dart';
  import 'package:red_donor_info_flutter/core/util/strings.dart';
  import 'package:red_donor_info_flutter/features/auth/presentation/bloc/login/login_bloc.dart';
  import 'package:red_donor_info_flutter/features/auth/presentation/bloc/login/login_event.dart';
  import 'package:red_donor_info_flutter/features/auth/presentation/bloc/login/login_state.dart';

  class LoginScreen extends StatefulWidget {
    const LoginScreen({super.key});

    @override
    State<LoginScreen> createState() => _LoginScreenState();
  }

  class _LoginScreenState extends State<LoginScreen> {
    final _formKey = GlobalKey<FormState>();
    final _emailController = TextEditingController(text: "patelpinkal0691@gmail.com");
    final _passwordController = TextEditingController(text: "P!nkal@6191");

    void _submitLogin(BuildContext context) {
      if (_formKey.currentState!.validate()) {
        context.read<LoginBloc>().add(
          LoginSubmitted(
            mobile:  _emailController.text.trim(),
            password: _passwordController.text.trim(),
          ),
        );
      }
    }

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        body: BlocConsumer<LoginBloc, LoginState>(
          listener: (context, state) {
            if (state is LoginSuccess) {
              final response = state.response;
              // if (response['status'] == 'error') {
              //   ScaffoldMessenger.of(context).showSnackBar(
              //     SnackBar(content: Text(response['message'])),
              //   );
              //   return;
              // }
              // set home screen
              if (response.userdata != null &&
                  response.userdata!.isNotEmpty &&
                  response.userdata?[0].signupVerificationcode == "0") {

                Navigator.pushReplacementNamed(context, '/home');
                // Navigator.pushNamed(context, '/verify_email', arguments: response.userdata?[0].donorEmail);
                // ScaffoldMessenger.of(context).showSnackBar(
                //   SnackBar(content: Text("Please verify your email: ${response.message}")),
                // );
                // return;
              }
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(response.message ?? '')),
              );
            } else if (state is LoginFailure) {
              // Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.error)),
              );
            }
          },
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(24.0),
              child: Form(
                key: _formKey,
                child: ListView(
                  children: [
                    const SizedBox(height: 80),
                    const Text(AppStrings.hi, style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                    const Text(AppStrings.welcomeBack, style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    const Text(AppStrings.signInToContinue, style: TextStyle(fontSize: 16, color: Colors.grey)),
                    const SizedBox(height: 40),
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(labelText: AppStrings.emailAddress),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) return AppStrings.enterEmailAddress;
                        if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) return AppStrings.enterValidEmailAddress;
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    TextFormField(
                      controller: _passwordController,
                      obscureText: true,
                      decoration: const InputDecoration(labelText: AppStrings.password),
                      validator: (value) => value == null || value.isEmpty ? AppStrings.enterPassword : null,
                    ),
                    const SizedBox(height: 10),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/forgot_password');
                        },
                        child: const Text(AppStrings.forgotPassword, style: TextStyle(color: Colors.red)),
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      onPressed: state is LoginLoading ? null : () => _submitLogin(context),
                      child: state is LoginLoading
                          ? const SpinKitThreeBounce(color: Colors.white, size: 20)
                          : const Text(AppStrings.logIn, style: TextStyle(fontSize: 18, color: Colors.white)),
                    ),
                    const SizedBox(height: 30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(AppStrings.newUser),
                        TextButton(
                          onPressed: () => Navigator.pushNamed(context, '/signup'),
                          child: const Text(AppStrings.signUp, style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      );
    }
  }