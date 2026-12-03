import 'package:equatable/equatable.dart';

abstract class ChatDetailEvent extends Equatable {
  const ChatDetailEvent();

  @override
  List<Object> get props => [];
}

class LoadChatHistory extends ChatDetailEvent {
  final String donorId;
  final String receiverId;

  const LoadChatHistory({required this.donorId, required this.receiverId});

  @override
  List<Object> get props => [donorId, receiverId];
}

class SendChatMessage extends ChatDetailEvent {
  final String senderId;
  final String receiverId;
  final String msgText;

  const SendChatMessage({
    required this.senderId,
    required this.receiverId,
    required this.msgText,
  });

  @override
  List<Object> get props => [senderId, receiverId, msgText];
}
