import 'package:equatable/equatable.dart';
import 'package:red_donor_info_flutter/features/chat/data/models/chat_message_model.dart';

abstract class ChatDetailState extends Equatable {
  const ChatDetailState();

  @override
  List<Object> get props => [];
}

class ChatDetailInitial extends ChatDetailState {}

class ChatDetailLoading extends ChatDetailState {}

class ChatDetailLoaded extends ChatDetailState {
  final List<ChatMessageModel> messages;

  const ChatDetailLoaded(this.messages);

  @override
  List<Object> get props => [messages];
}

class ChatDetailError extends ChatDetailState {
  final String error;

  const ChatDetailError(this.error);

  @override
  List<Object> get props => [error];
}

class MessageSentSuccess extends ChatDetailState {}
