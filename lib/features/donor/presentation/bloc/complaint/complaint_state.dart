import 'package:equatable/equatable.dart';

abstract class ComplaintState extends Equatable {
  const ComplaintState();
  @override
  List<Object?> get props => [];
}

class ComplaintInitial extends ComplaintState {}
class ComplaintLoading extends ComplaintState {}
class ComplaintSuccess extends ComplaintState {
  final String message;
  const ComplaintSuccess(this.message);
  @override
  List<Object?> get props => [message];
}
class ComplaintError extends ComplaintState {
  final String error;
  const ComplaintError(this.error);
  @override
  List<Object?> get props => [error];
}
