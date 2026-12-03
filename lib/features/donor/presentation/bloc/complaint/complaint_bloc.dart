import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:red_donor_info_flutter/features/donor/domain/repositories/donor_repository.dart';
import 'complaint_event.dart';
import 'complaint_state.dart';

class ComplaintBloc extends Bloc<ComplaintEvent, ComplaintState> {
  final DonorRepository repository;

  ComplaintBloc(this.repository) : super(ComplaintInitial()) {
    on<SubmitComplaintRequested>(_onSubmitComplaintRequested);
  }

  Future<void> _onSubmitComplaintRequested(
      SubmitComplaintRequested event, Emitter<ComplaintState> emit) async {
    emit(ComplaintLoading());
    try {
      final now = DateTime.now();
      final datetime = "${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}-${now.year} ${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}";

      final response = await repository.submitComplaint(
        complainantId: event.complainantId,
        complainedOfId: event.complainedOfId,
        title: event.title,
        desc: event.desc,
        datetime: datetime,
      );

      if (response.success == 1) {
        emit(ComplaintSuccess(response.message ?? "Complaint submitted"));
      } else {
        emit(ComplaintError(response.message ?? "Failed to submit complaint"));
      }
    } catch (e) {
      emit(ComplaintError(e.toString()));
    }
  }
}
