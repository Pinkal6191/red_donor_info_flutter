abstract class MessageEvent {}

class LoadMessages extends MessageEvent {
  final String donorId;

  LoadMessages({required this.donorId});
}
