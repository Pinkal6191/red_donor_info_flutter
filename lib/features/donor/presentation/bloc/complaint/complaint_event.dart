import 'package:equatable/equatable.dart';

abstract class ComplaintEvent extends Equatable {
  const ComplaintEvent();
  @override
  List<Object?> get props => [];
}

class SubmitComplaintRequested extends ComplaintEvent {
  final String complainantId;
  final String complainedOfId;
  final String title;
  final String desc;

  const SubmitComplaintRequested({
    required this.complainantId,
    required this.complainedOfId,
    required this.title,
    required this.desc,
  });

  @override
  List<Object?> get props => [complainantId, complainedOfId, title, desc];
}
