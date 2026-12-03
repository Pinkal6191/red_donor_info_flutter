import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:red_donor_info_flutter/core/network/api_endpoints.dart';
import 'package:red_donor_info_flutter/core/network/base_service.dart';
import 'package:red_donor_info_flutter/core/data/models/base_response_model.dart';
import 'package:red_donor_info_flutter/features/chat/data/models/chat_message_model.dart';
import 'package:red_donor_info_flutter/features/chat/data/models/message_model.dart';

class MessageApiService with BaseService {
  Future<MessageResponse> fetchMessageList(String donorId) async {
    var baseResponse = MessageResponse();
    await apiRequest(
      url: ApiEndpoints.chatListAllUrl,
      method: ApiMethod.post,
      onSuccess: (response) {
        final decodeData = jsonDecode(response);
        baseResponse = MessageResponse.fromJson(decodeData);
      },
      onError: (error) {
        print(error);
      },
      queries: {
        'donor_id': donorId,
      },
    );
    return baseResponse;
  }

  Future<ChatDetailResponse> fetchChatHistory(String donorId, String receiverId) async {
    var baseResponse = ChatDetailResponse();
    await apiRequest(
      url: ApiEndpoints.messagesGetUrl,
      method: ApiMethod.post,
      onSuccess: (response) {
        final decodeData = jsonDecode(response);
        baseResponse = ChatDetailResponse.fromJson(decodeData);
      },
      onError: (error) {
        print(error);
      },
      queries: {
        'donor_id': donorId,
        'receiver_id': receiverId,
      },
    );
    return baseResponse;
  }

  Future<BaseResponse> sendMessage(
      String senderId, String receiverId, String msgText) async {
    var baseResponse = BaseResponse();
    final now = DateTime.now();
    final msgDate = "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";
    final msgTime = "${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}";

    await apiRequest(
      url: ApiEndpoints.messagesSendUrl,
      method: ApiMethod.post,
      onSuccess: (response) {
        final decodeData = jsonDecode(response);
        baseResponse = BaseResponse.fromJson(decodeData);
      },
      onError: (error) {
        print(error);
      },
      queries: {
        'sender_id': senderId,
        'receiver_id': receiverId,
        'msg_text': msgText,
        'msg_date': msgDate,
        'msg_time': msgTime,
      },
    );
    return baseResponse;
  }
}