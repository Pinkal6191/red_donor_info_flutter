import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:red_donor_info_flutter/features/chat/domain/repositories/message_repository.dart';
import 'chat_detail_event.dart';
import 'chat_detail_state.dart';

class ChatDetailBloc extends Bloc<ChatDetailEvent, ChatDetailState> {
  final MessageApiService apiService;

  ChatDetailBloc(this.apiService) : super(ChatDetailInitial()) {
    on<LoadChatHistory>(_onLoadChatHistory);
    on<SendChatMessage>(_onSendChatMessage);
  }

  Future<void> _onLoadChatHistory(
      LoadChatHistory event, Emitter<ChatDetailState> emit) async {
    emit(ChatDetailLoading());
    try {
      final response = await apiService.fetchChatHistory(event.donorId, event.receiverId);
      if (response.success == 1) {
        emit(ChatDetailLoaded(response.msgdata ?? []));
      } else {
        emit(ChatDetailError(response.message ?? "Failed to load chat history"));
      }
    } catch (e) {
      emit(ChatDetailError(e.toString()));
    }
  }

  Future<void> _onSendChatMessage(
      SendChatMessage event, Emitter<ChatDetailState> emit) async {
    try {
      final response = await apiService.sendMessage(
          event.senderId, event.receiverId, event.msgText);
      if (response.success == 1) {
        // After sending, we could either emit a success state or just reload history
        // Real-time apps usually append locally, but for simplicity let's reload
        add(LoadChatHistory(donorId: event.senderId, receiverId: event.receiverId));
      } else {
        emit(ChatDetailError(response.message ?? "Failed to send message"));
      }
    } catch (e) {
      emit(ChatDetailError(e.toString()));
    }
  }
}
