import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:red_donor_info_flutter/features/donor/data/models/donor_model.dart';
import 'package:red_donor_info_flutter/features/donor/domain/repositories/ReviewApiService.dart';
import 'package:red_donor_info_flutter/features/donor/presentation/bloc/Review/ReviewBloc.dart';
import 'package:red_donor_info_flutter/features/donor/presentation/bloc/Review/ReviewEvent.dart';
import 'package:red_donor_info_flutter/features/donor/presentation/bloc/Review/ReviewState.dart';
class ReviewScreen extends StatefulWidget {
  final Donor user;

  const ReviewScreen({required this.user, super.key});

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  final TextEditingController reviewController = TextEditingController();
  final TextEditingController headlineController = TextEditingController();
  double rating = 5.0;
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ReviewBloc(ReviewApiService()), // ✅ Inject ReviewApiService
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Write a Review", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
          backgroundColor: Colors.red,
          foregroundColor: Colors.white,
        ),
        body: BlocConsumer<ReviewBloc, ReviewState>(
          listener: (context, state) {
            if (state is ReviewSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.baseResponse.message ?? "Review submitted successfully")));
              Navigator.pop(context);
            } else if (state is ReviewFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.error)));
            }
          },
          builder: (context, state) {
            if (state is ReviewLoading) {
              return Center(child: CircularProgressIndicator());
            }

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Profile
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: Colors.grey[300],
                          backgroundImage: (widget.user.donorProfilePic != null && widget.user.donorProfilePic!.isNotEmpty)
                              ? NetworkImage(widget.user.donorProfilePic!)
                              : null,
                          child: (widget.user.donorProfilePic == null || widget.user.donorProfilePic!.isEmpty)
                              ? Icon(Icons.person, size: 40, color: Colors.red)
                              : null,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(widget.user.donorName.toString(),
                                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              Text("Age: ${widget.user.donorAge}"),
                              Text("Address: ${widget.user.donorAddress}",
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(fontSize: 14),
                                softWrap: true,),
                            ],
                          ),
                        )
                      ],
                    ),

                    const SizedBox(height: 16),

                    // Rating Stars
                    RatingBar.builder(
                      initialRating: 5.0,
                      minRating: 1,
                      direction: Axis.horizontal,
                      allowHalfRating: false,
                      itemCount: 5,
                      itemSize: 36,
                      unratedColor: Colors.grey.shade300,
                      itemPadding: const EdgeInsets.symmetric(horizontal: 4.0),
                      itemBuilder: (context, _) => const Icon(Icons.star, color: Colors.red),
                      onRatingUpdate: (value) {
                        setState(() {
                          rating = value;
                        });
                      },
                    ),

                    const SizedBox(height: 16),
                    Text("Write your review:", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    Text("How was your appointment experience with ${widget.user.donorName}?"),
                    const SizedBox(height: 8),

                    // ✅ Review Text - with validation
                    TextFormField(
                      controller: reviewController,
                      maxLines: 4,
                      decoration: InputDecoration(
                        hintText: "Type your experience",
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Please enter your review content";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),

                    // ✅ Headline - with validation
                    TextFormField(
                      controller: headlineController,
                      decoration: InputDecoration(
                        hintText: "Headline for your review",
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Please enter title";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            final now = DateTime.now();
                            final reviewDatetime =
                                "${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}-${now.year} ${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}";

                            context.read<ReviewBloc>().add(
                              ReviewSubmitted(
                                donorId: widget.user.donorId.toString(),
                                reviewerId: "123", // Replace with actual logged-in user ID
                                rating: rating.toString(),
                                reviewTitle: headlineController.text.trim(),
                                reviewContent: reviewController.text.trim(),
                                reviewDateTime: reviewDatetime,
                              ),
                            );
                          }
                        },
                        child: const Text(
                          "SUBMIT",
                          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}