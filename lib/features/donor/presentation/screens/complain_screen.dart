import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:red_donor_info_flutter/core/util/user_cubit.dart';
import 'package:red_donor_info_flutter/features/donor/domain/repositories/donor_repository.dart';
import 'package:red_donor_info_flutter/features/donor/presentation/bloc/complaint/complaint_bloc.dart';
import 'package:red_donor_info_flutter/features/donor/presentation/bloc/complaint/complaint_event.dart';
import 'package:red_donor_info_flutter/features/donor/presentation/bloc/complaint/complaint_state.dart';
import 'package:red_donor_info_flutter/features/donor/data/models/donor_model.dart';

class ComplaintScreen extends StatefulWidget {
  final Donor targetUser;

  const ComplaintScreen({required this.targetUser, super.key});

  @override
  State<ComplaintScreen> createState() => _ComplaintScreenState();
}

class _ComplaintScreenState extends State<ComplaintScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final user = context.read<UserCubit>().state;
    if (user == null) return const Scaffold(body: Center(child: Text("Please login to report")));

    return BlocProvider(
      create: (context) => ComplaintBloc(DonorRepository()),
      child: BlocConsumer<ComplaintBloc, ComplaintState>(
        listener: (context, state) {
          if (state is ComplaintSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
            Navigator.pop(context);
          } else if (state is ComplaintError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error)),
            );
          }
        },
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              title: const Text("Report User", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              backgroundColor: Colors.red,
              leading: const BackButton(color: Colors.white),
            ),
            body: state is ComplaintLoading
                ? const Center(child: CircularProgressIndicator())
                : SingleChildScrollView(
                    padding: const EdgeInsets.all(16.0),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Reporting: ${widget.targetUser.donorName}",
                              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 24),
                          TextFormField(
                            controller: _titleController,
                            decoration: const InputDecoration(
                              labelText: "Subject",
                              border: OutlineInputBorder(),
                            ),
                            validator: (v) => v!.isEmpty ? "Enter subject" : null,
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: _descController,
                            maxLines: 5,
                            decoration: const InputDecoration(
                              labelText: "Description",
                              border: OutlineInputBorder(),
                            ),
                            validator: (v) => v!.isEmpty ? "Enter description" : null,
                          ),
                          const SizedBox(height: 32),
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  context.read<ComplaintBloc>().add(SubmitComplaintRequested(
                                        complainantId: user.donorId.toString(),
                                        complainedOfId: widget.targetUser.donorId.toString(),
                                        title: _titleController.text,
                                        desc: _descController.text,
                                      ));
                                }
                              },
                              child: const Text("SUBMIT REPORT",
                                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                            ),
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
