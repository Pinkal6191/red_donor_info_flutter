import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:red_donor_info_flutter/core/util/user_cubit.dart';
import 'package:red_donor_info_flutter/features/profile/domain/repositories/profile_repository.dart';
import 'package:red_donor_info_flutter/features/profile/presentation/bloc/profile/profile_bloc.dart';
import 'package:red_donor_info_flutter/features/profile/presentation/bloc/profile/profile_event.dart';
import 'package:red_donor_info_flutter/features/profile/presentation/bloc/profile/profile_state.dart';
import 'package:red_donor_info_flutter/features/auth/data/models/login_response_model.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _cityController;
  late TextEditingController _addressController;
  late TextEditingController _dobController;
  String? _selectedGender;
  String? _selectedBloodGroup;
  String? _profilePicUrl;
  File? _imageFile;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    final user = context.read<UserCubit>().state;
    _nameController = TextEditingController(text: user?.donorName);
    _emailController = TextEditingController(text: user?.donorEmail);
    _phoneController = TextEditingController(text: user?.donorMobileno);
    _cityController = TextEditingController(text: user?.donorCity);
    _addressController = TextEditingController(text: user?.donorAddress);
    _dobController = TextEditingController(text: user?.donorDob);
    _selectedGender = user?.donorGender;
    _selectedBloodGroup = user?.donorBloodGroup;
    _profilePicUrl = user?.donorProfilePic;
  }

  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _imageFile = File(pickedFile.path);
      });
      // Optionally upload immediately or wait for save
      final user = context.read<UserCubit>().state;
      if (user != null) {
        context.read<ProfileBloc>().add(UploadProfileImageRequested(
              donorId: user.donorId.toString(),
              imageFile: _imageFile!,
            ));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = context.read<UserCubit>().state;
    if (user == null) return const Scaffold(body: Center(child: Text("Not logged in")));

    return BlocProvider(
      create: (context) => ProfileBloc(ProfileRepository(), context.read<UserCubit>()),
      child: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (state is ProfileUpdateSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.response.message ?? "Profile updated")),
            );
            Navigator.pop(context);
          } else if (state is ProfileImageUploadSuccess) {
            _profilePicUrl = state.pimgUrl;
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Profile picture uploaded")),
            );
          } else if (state is ProfileError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error)),
            );
          }
        },
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              title: const Text("Edit Profile", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              backgroundColor: Colors.red,
              leading: const BackButton(color: Colors.white),
            ),
            body: state is ProfileLoading
                ? const Center(child: CircularProgressIndicator())
                : SingleChildScrollView(
                    padding: const EdgeInsets.all(16.0),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          GestureDetector(
                            onTap: _pickImage,
                            child: Stack(
                              children: [
                                CircleAvatar(
                                  radius: 50,
                                  backgroundImage: _imageFile != null
                                      ? FileImage(_imageFile!)
                                      : (_profilePicUrl != null && _profilePicUrl!.isNotEmpty
                                          ? NetworkImage(_profilePicUrl!)
                                          : null) as ImageProvider?,
                                  child: (_imageFile == null && (_profilePicUrl == null || _profilePicUrl!.isEmpty))
                                      ? const Icon(Icons.person, size: 50)
                                      : null,
                                ),
                                Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child: Container(
                                    padding: const EdgeInsets.all(4),
                                    decoration: const BoxDecoration(
                                      color: Colors.red,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(Icons.camera_alt, color: Colors.white, size: 20),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),
                          TextFormField(
                            controller: _nameController,
                            decoration: const InputDecoration(labelText: "Name"),
                            validator: (v) => v!.isEmpty ? "Enter name" : null,
                          ),
                          TextFormField(
                            controller: _emailController,
                            decoration: const InputDecoration(labelText: "Email"),
                            validator: (v) => v!.isEmpty ? "Enter email" : null,
                          ),
                          TextFormField(
                            controller: _phoneController,
                            decoration: const InputDecoration(labelText: "Mobile"),
                            validator: (v) => v!.isEmpty ? "Enter mobile" : null,
                          ),
                          TextFormField(
                            controller: _cityController,
                            decoration: const InputDecoration(labelText: "City"),
                            validator: (v) => v!.isEmpty ? "Enter city" : null,
                          ),
                          TextFormField(
                            controller: _addressController,
                            decoration: const InputDecoration(labelText: "Address"),
                            validator: (v) => v!.isEmpty ? "Enter address" : null,
                          ),
                          TextFormField(
                            controller: _dobController,
                            readOnly: true,
                            decoration: const InputDecoration(labelText: "Date of Birth"),
                            onTap: () async {
                              DateTime? pickedDate = await showDatePicker(
                                context: context,
                                initialDate: DateTime.now(),
                                firstDate: DateTime(1900),
                                lastDate: DateTime.now(),
                              );
                              if (pickedDate != null) {
                                _dobController.text = "${pickedDate.day}-${pickedDate.month}-${pickedDate.year}";
                              }
                            },
                          ),
                          const SizedBox(height: 16),
                          DropdownButtonFormField<String>(
                            value: _selectedGender,
                            items: ["Male", "Female", "Other"]
                                .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                                .toList(),
                            onChanged: (v) => setState(() => _selectedGender = v),
                            decoration: const InputDecoration(labelText: "Gender"),
                          ),
                          DropdownButtonFormField<String>(
                            value: _selectedBloodGroup,
                            items: ["A+", "A-", "B+", "B-", "O+", "O-", "AB+", "AB-"]
                                .map((b) => DropdownMenuItem(value: b, child: Text(b)))
                                .toList(),
                            onChanged: (v) => setState(() => _selectedBloodGroup = v),
                            decoration: const InputDecoration(labelText: "Blood Group"),
                          ),
                          const SizedBox(height: 32),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  context.read<ProfileBloc>().add(UpdateProfileSubmitted(
                                        donorId: user.donorId.toString(),
                                        name: _nameController.text,
                                        city: _cityController.text,
                                        email: _emailController.text,
                                        gender: _selectedGender ?? "",
                                        mobile: _phoneController.text,
                                        age: user.donorAge.toString(), // Age calculated from DOB usually
                                        bloodGroup: _selectedBloodGroup ?? "",
                                        address: _addressController.text,
                                        dob: _dobController.text,
                                        pimgUrl: _profilePicUrl ?? "",
                                      ));
                                }
                              },
                              child: const Text("SAVE CHANGES", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.pushNamed(context, '/change_password');
                            },
                            child: const Text("Change Password", style: TextStyle(color: Colors.red)),
                          ),
                        ],
                      ),
                    ),
                  ),
          );
        },
      ),
    );
  }
}
