import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_google_places_sdk/flutter_google_places_sdk.dart';
import 'package:red_donor_info_flutter/features/auth/presentation/screens/verify_email_screen.dart';
import 'package:red_donor_info_flutter/core/util/strings.dart';
import 'package:red_donor_info_flutter/core/util/utils.dart';
import 'package:red_donor_info_flutter/features/auth/domain/repositories/signup_api_service.dart';
import 'package:red_donor_info_flutter/features/auth/presentation/bloc/signup/signup_bloc.dart';
import 'package:red_donor_info_flutter/features/auth/presentation/bloc/signup/signup_event.dart';
import 'package:red_donor_info_flutter/features/auth/presentation/bloc/signup/signup_state.dart';

const String kGoogleApiKey = AppStrings.placeAPIKey ?? '';

class SignUpScreen extends StatefulWidget {
  final ValueChanged<String>? onLocationSelected;
  final String? initialValue;

  const SignUpScreen({
    super.key,
    this.onLocationSelected,
    this.initialValue,
  });

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  TextEditingController controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  final confirmCtrl = TextEditingController();
  final dobCtrl = TextEditingController();
  final addressCtrl = TextEditingController();
  final areaCtrl = TextEditingController();
  final cityCtrl = TextEditingController();
  late int age;
  String? selectedGender;
  String? selectedBloodGroup;

  String? donor_latitude;
  String? donor_longitude;

  bool isTermsAccepted = false;
  late final FlutterGooglePlacesSdk _places =
      FlutterGooglePlacesSdk(kGoogleApiKey);

  void _submitSignup(BuildContext context) {
    if (!isTermsAccepted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppStrings.acceptTermsMessage)),
      );
      return;
    }
    if (_formKey.currentState!.validate()) {
      context.read<SignupBloc>().add(SignupSubmitted(
            name: nameCtrl.text,
            city: cityCtrl.text,
            email: emailCtrl.text,
            age: age.toString(),
            gender: selectedGender ?? '',
            bloodGroup: selectedBloodGroup ?? '',
            password: passwordCtrl.text,
            phone: phoneCtrl.text,
            latitude: donor_latitude.toString(),
            longitude: donor_longitude.toString(),
            address: "${addressCtrl.text} ${areaCtrl.text}",
            dob: dobCtrl.text,
            signupDateTime: DateTime.now().toString(),
          ));
    }
  }

  @override
  void initState() {
    super.initState();

    _places.isInitialized().then((value) {
      debugPrint('Places Initialized: $value');
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SignupBloc(SignupApiService()),
      child: Scaffold(
        body: BlocConsumer<SignupBloc, SignupState>(
          listener: (context, state) {
            if (state is SignupSuccess) {
              if (state.baseResponse.message != null &&
                  !state.baseResponse.message!.contains("already exists")) {
                Navigator.pushNamed(
                  context,
                  '/verify_email',
                  arguments: {'email': emailCtrl.text},
                );
              }
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(Utils.stripHtmlTags(state.baseResponse.message ?? ''))),
              );

            } else if (state is SignupFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.error)),
              );
            }
          },
          builder: (context, state) {
            return Stack(
              children: [
                SingleChildScrollView(
                  padding: const EdgeInsets.all(24.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 16),
                        IconButton(
                          icon:
                              const Icon(Icons.arrow_back, color: Colors.grey),
                          onPressed: () => Navigator.pop(context),
                        ),
                        const SizedBox(height: 16),
                        const Text(AppStrings.hello,
                            style: TextStyle(
                                fontSize: 28, fontWeight: FontWeight.bold)),
                        const Text(AppStrings.createAccount,
                            style: TextStyle(
                                fontSize: 28, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        const Text(AppStrings.signUpToContinue,
                            style: TextStyle(color: Colors.grey)),
                        const SizedBox(height: 32),
                        TextFormField(
                          controller: nameCtrl,
                          decoration:
                              const InputDecoration(labelText: AppStrings.name),
                          validator: (v) =>
                              v!.isEmpty ? AppStrings.enterName : null,
                        ),
                        TextFormField(
                          controller: phoneCtrl,
                          keyboardType: TextInputType.phone,
                          decoration: const InputDecoration(
                              labelText: AppStrings.mobile),
                          validator: (v) =>
                              v!.isEmpty ? AppStrings.enterMobile : null,
                        ),
                        TextFormField(
                          controller: emailCtrl,
                          keyboardType: TextInputType.emailAddress,
                          decoration: const InputDecoration(
                              labelText: AppStrings.email),
                          validator: (v) =>
                              v!.isEmpty ? AppStrings.enterEmail : null,
                        ),
                        TextFormField(
                          controller: dobCtrl,
                          readOnly: true,
                          decoration: const InputDecoration(
                              labelText: AppStrings.dateOfBirth),
                          onTap: () async {
                            DateTime? pickedDate = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(1900),
                              lastDate: DateTime.now(),
                            );
                            if (pickedDate != null) {
                              dobCtrl.text =
                                  "${pickedDate.day}-${pickedDate.month}-${pickedDate.year}";
                            }
                          },
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return AppStrings.selectDateOfBirth;
                            }
                            // Parse the date from the controller
                            List<String> parts = value.split('-');
                            if (parts.length == 3) {
                              DateTime? birthDate = DateTime.tryParse(
                                "${parts[2]}-${parts[1].padLeft(2, '0')}-${parts[0].padLeft(2, '0')}",
                              );
                              if (!validateAge(birthDate)) {
                                // ScaffoldMessenger.of(context).showSnackBar(
                                //   const SnackBar(
                                //       content: Text(
                                //           AppStrings.ageValidationMessage)),
                                // );
                                return AppStrings.ageValidationMessage;
                              }
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        const Text(AppStrings.gender),
                        Column(
                          children: [
                            RadioListTile(
                              title: const Text(AppStrings.male),
                              value: AppStrings.male,
                              groupValue: selectedGender,
                              onChanged: (value) =>
                                  setState(() => selectedGender = value),
                            ),
                            RadioListTile(
                              title: const Text(AppStrings.female),
                              value: AppStrings.female,
                              groupValue: selectedGender,
                              onChanged: (value) =>
                                  setState(() => selectedGender = value),
                            ),
                            RadioListTile(
                              title: const Text(AppStrings.other),
                              value: AppStrings.other,
                              groupValue: selectedGender,
                              onChanged: (value) =>
                                  setState(() => selectedGender = value),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        DropdownButtonFormField<String>(
                          value: selectedBloodGroup,
                          items: [
                            AppStrings.selectBloodGroup,
                            "A+",
                            "A-",
                            "B+",
                            "B-",
                            "O+",
                            "O-",
                            "AB+",
                            "AB-"
                          ]
                              .map((bloodGroup) => DropdownMenuItem(
                                    value: bloodGroup ==
                                            AppStrings.selectBloodGroup
                                        ? null
                                        : bloodGroup,
                                    child: Text(bloodGroup),
                                  ))
                              .toList(),
                          onChanged: (value) =>
                              setState(() => selectedBloodGroup = value),
                          decoration: const InputDecoration(
                              labelText: AppStrings.bloodGroup),
                          validator: (v) =>
                              v == null ? AppStrings.selectBloodGroup : null,
                        ),
                        const SizedBox(height: 16),
                        Autocomplete<AutocompletePrediction>(
                          optionsBuilder: (textEditingValue) async {
                            if (textEditingValue.text.isEmpty) {
                              return const Iterable.empty();
                            }
                            final result =
                                await _places.findAutocompletePredictions(
                                    textEditingValue.text);
                            return result.predictions;
                          },
                          displayStringForOption: (prediction) =>
                              prediction.fullText,
                          onSelected: (prediction) async {
                            final result = await _places.fetchPlace(
                              prediction.placeId,
                              fields: [
                                PlaceField.Name,
                                PlaceField.Address,
                                PlaceField.Location,
                              ],
                            );
                            addressCtrl.text = result.place?.address ??
                                result.place?.name ??
                                '';
                            donor_latitude =
                                result.place?.latLng?.lat.toString();
                            donor_longitude =
                                result.place?.latLng?.lng.toString();
                          },
                          fieldViewBuilder:
                              (context, textEditingController, focusNode, _) {
                            return TextField(
                              controller: textEditingController,
                              focusNode: focusNode,
                              decoration: const InputDecoration(
                                  hintText: AppStrings.address),
                            );
                          },
                        ),
                        TextFormField(
                          controller: areaCtrl,
                          decoration: const InputDecoration(
                              labelText: AppStrings.areaOfAddress),
                          // validator: (v) =>
                          //     v!.isEmpty ? AppStrings.enterArea : null,
                        ),
                        TextFormField(
                          controller: cityCtrl,
                          decoration:
                              const InputDecoration(labelText: AppStrings.city),
                          validator: (v) =>
                              v!.isEmpty ? AppStrings.enterCity : null,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: passwordCtrl,
                          obscureText: true,
                          decoration: const InputDecoration(
                              labelText: AppStrings.password),
                          validator: (v) => v!.length < 6
                              ? AppStrings.passwordTooShort
                              : null,
                        ),
                        TextFormField(
                          controller: confirmCtrl,
                          obscureText: true,
                          decoration: const InputDecoration(
                              labelText: AppStrings.confirmPassword),
                          validator: (v) => v != passwordCtrl.text
                              ? AppStrings.passwordsDontMatch
                              : null,
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Checkbox(
                              value: isTermsAccepted,
                              onChanged: (value) =>
                                  setState(() => isTermsAccepted = value!),
                            ),
                            const Expanded(
                                child: Text(AppStrings.termsAndConditions)),
                          ],
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red),
                            onPressed: () {

                              if (state is SignupLoading) return;
                              _submitSignup(context);
                            },
                            child: const Text(AppStrings.signUp,
                                style: TextStyle(
                                    fontSize: 18, color: Colors.white)),
                          ),
                        ),
                        const SizedBox(height: 24),
                        Center(
                          child: Text.rich(
                            TextSpan(
                              text: AppStrings.alreadyHaveAccount,
                              children: [
                                TextSpan(
                                  text: AppStrings.logIn,
                                  style: const TextStyle(color: Colors.red),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () =>
                                        Navigator.pushReplacementNamed(
                                            context, '/login'),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (state is SignupLoading)
                  Container(
                    color: Colors.black.withOpacity(0.3),
                    child: const Center(
                        child: CircularProgressIndicator(color: Colors.red)),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  String getAge(int year, int month, int day) {
    DateTime today = DateTime.now();
    DateTime dob = DateTime(year, month, day);

    int age = today.year - dob.year;
    if (today.month < dob.month ||
        (today.month == dob.month && today.day < dob.day)) {
      age--;
    }

    return age.toString();
  }

  bool validateAge(DateTime? birthDate) {
    if (birthDate == null) return true; // Or handle empty value

    age = int.parse(getAge(birthDate.year, birthDate.month, birthDate.day));
    if (age < 18 || age > 65) {
      // Show error
      print("Allowed age is between 18 and 65.");
      return false;
    }
    return true;
  }
}
