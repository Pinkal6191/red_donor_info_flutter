import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:red_donor_info_flutter/features/chat/domain/repositories/message_repository.dart';
import 'package:red_donor_info_flutter/features/chat/presentation/bloc/message/MessageEvent.dart';
import 'package:red_donor_info_flutter/features/chat/presentation/bloc/message/message_state.dart';

class MessageBloc extends Bloc<MessageEvent, MessageState> {
  final MessageApiService apiService;


  MessageBloc(this.apiService) : super(MessageInitial()) {
    on<LoadMessages>(_onLoadMessages);
  }

  Future<void> _onLoadMessages(
      LoadMessages event, Emitter<MessageState> emit) async {
    emit(MessageLoading());

    try {
      final messages = await apiService.fetchMessageList(event.donorId);
      emit(MessageLoaded(messages.msgdonorlist!));
    } catch (e) {
      emit(MessageError('Failed to load messages: ${e.toString()}'));
    }
  }
}