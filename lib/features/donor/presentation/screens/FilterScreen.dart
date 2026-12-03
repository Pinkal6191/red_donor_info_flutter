import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:red_donor_info_flutter/features/donor/domain/repositories/FilterDonorsRepository.dart';

import 'package:red_donor_info_flutter/features/donor/presentation/bloc/filter/filter_bloc.dart';
import 'package:red_donor_info_flutter/features/donor/presentation/bloc/filter/filter_event.dart';
import 'package:red_donor_info_flutter/features/donor/presentation/bloc/filter/filter_state.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  String selectedBloodGroup = 'A+';
  int minAge = 18;
  int maxAge = 65;
  String gender = 'Male';
  int distance = 100;

  final bloodGroups = ['A+', 'A-', 'B+', 'B-', 'O+', 'O-', 'AB+', 'AB-'];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => FilterBloc(filterDonorsRepository()), // ✅ Inject your repository
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.red,
          title: const Text(
            'Filter',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          leading: const BackButton(color: Colors.white),
        ),
        body: BlocConsumer<FilterBloc, FilterState>(
          listener: (context, state) {
            if (state is FilterLoaded) {
              // Pop and return the filtered donor list
              Navigator.pop(context, state.donors);
            } else if (state is FilterError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            }
          },
          builder: (context, state) {
            return Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: ListView(
                    children: [
                      const Text("Blood Group"),
                      DropdownButtonFormField<String>(
                        value: selectedBloodGroup,
                        items: bloodGroups
                            .map((group) => DropdownMenuItem(
                          value: group,
                          child: Text(group),
                        ))
                            .toList(),
                        onChanged: (value) {
                          setState(() {
                            selectedBloodGroup = value!;
                          });
                        },
                      ),
                      const SizedBox(height: 12),

                      const Text("Min Age"),
                      DropdownButtonFormField<int>(
                        value: minAge,
                        items: List.generate(48, (index) => index + 18)
                            .map((age) => DropdownMenuItem(
                          value: age,
                          child: Text(age.toString()),
                        ))
                            .toList(),
                        onChanged: (value) {
                          setState(() {
                            minAge = value!;
                          });
                        },
                      ),
                      const SizedBox(height: 12),

                      const Text("Max Age"),
                      DropdownButtonFormField<int>(
                        value: maxAge,
                        items: List.generate(48, (index) => index + 18)
                            .map((age) => DropdownMenuItem(
                          value: age,
                          child: Text(age.toString()),
                        ))
                            .toList(),
                        onChanged: (value) {
                          setState(() {
                            maxAge = value!;
                          });
                        },
                      ),
                      const SizedBox(height: 12),

                      const Text("Gender"),
                      Row(
                        children: [
                          Radio(
                            value: 'Male',
                            groupValue: gender,
                            onChanged: (value) {
                              setState(() {
                                gender = value!;
                              });
                            },
                          ),
                          const Text("Male"),
                          Radio(
                            value: 'Female',
                            groupValue: gender,
                            onChanged: (value) {
                              setState(() {
                                gender = value!;
                              });
                            },
                          ),
                          const Text("Female"),
                        ],
                      ),
                      const SizedBox(height: 12),

                      const Text("Distance (From current location in KM)"),
                      DropdownButtonFormField<int>(
                        value: distance,
                        items: [10, 25, 50, 75, 100]
                            .map((km) => DropdownMenuItem(
                          value: km,
                          child: Text("$km"),
                        ))
                            .toList(),
                        onChanged: (value) {
                          setState(() {
                            distance = value!;
                          });
                        },
                      ),
                      const SizedBox(height: 24),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          onPressed: () async {
                            // ✅ Get user location (if not already passed to this screen)
                            final position = await Geolocator.getCurrentPosition();

                            context.read<FilterBloc>().add(
                              ApplyFilter(
                                bloodGroup: selectedBloodGroup,
                                minAge: minAge,
                                maxAge: maxAge,
                                gender: gender,
                                distance: distance,
                                latitude: position.latitude.toString(),
                                longitude: position.longitude.toString(),
                              ),
                            );
                          },
                          child: const Text(
                            "Apply Filter",
                            style: TextStyle(color: Colors.white, fontSize: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                if (state is FilterLoading)
                  const Center(child: CircularProgressIndicator()),
              ],
            );
          },
        ),
      ),
    );
  }
}