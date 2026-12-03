import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:red_donor_info_flutter/core/util/user_cubit.dart';
import 'package:red_donor_info_flutter/features/chat/domain/repositories/message_repository.dart';
import 'package:red_donor_info_flutter/features/chat/presentation/bloc/chat_detail/chat_detail_bloc.dart';
import 'package:red_donor_info_flutter/features/chat/presentation/bloc/chat_detail/chat_detail_event.dart';
import 'package:red_donor_info_flutter/features/chat/presentation/bloc/chat_detail/chat_detail_state.dart';
import 'package:red_donor_info_flutter/features/donor/data/models/donor_model.dart';

class ChatDetailScreen extends StatefulWidget {
  final String receiverId;
  final String receiverName;
  final String? receiverProfilePic;

  const ChatDetailScreen({
    super.key,
    required this.receiverId,
    required this.receiverName,
    this.receiverProfilePic,
  });

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    final user = context.read<UserCubit>().state;
    if (user == null) {
      return const Scaffold(body: Center(child: Text("Please login to chat")));
    }

    return BlocProvider(
      create: (context) => ChatDetailBloc(MessageApiService())
        ..add(LoadChatHistory(
          donorId: user.donorId.toString(),
          receiverId: widget.receiverId,
        )),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.red,
          leading: const BackButton(color: Colors.white),
          title: Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundImage: widget.receiverProfilePic != null && widget.receiverProfilePic!.isNotEmpty
                    ? NetworkImage(widget.receiverProfilePic!)
                    : null,
                child: widget.receiverProfilePic == null || widget.receiverProfilePic!.isEmpty
                    ? const Icon(Icons.person, color: Colors.white, size: 20)
                    : null,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  widget.receiverName,
                  style: const TextStyle(color: Colors.white, fontSize: 18),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
        body: Column(
          children: [
            Expanded(
              child: BlocBuilder<ChatDetailBloc, ChatDetailState>(
                builder: (context, state) {
                  if (state is ChatDetailLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is ChatDetailLoaded) {
                    final messages = state.messages;
                    if (messages.isEmpty) {
                      return const Center(child: Text("No messages yet. Say hi!"));
                    }

                    // Auto-scroll to bottom
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      if (_scrollController.hasClients) {
                        _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
                      }
                    });

                    return ListView.builder(
                      controller: _scrollController,
                      padding: const EdgeInsets.all(16),
                      itemCount: messages.length,
                      itemBuilder: (context, index) {
                        final msg = messages[index];
                        final isMe = msg.senderId == user.donorId.toString();

                        return Align(
                          alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                          child: Container(
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                            decoration: BoxDecoration(
                              color: isMe ? Colors.red : Colors.grey[200],
                              borderRadius: BorderRadius.only(
                                topLeft: const Radius.circular(16),
                                topRight: const Radius.circular(16),
                                bottomLeft: isMe ? const Radius.circular(16) : Radius.zero,
                                bottomRight: isMe ? Radius.zero : const Radius.circular(16),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                              children: [
                                Text(
                                  msg.msgText ?? "",
                                  style: TextStyle(
                                    color: isMe ? Colors.white : Colors.black87,
                                    fontSize: 15,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "${msg.msgTime ?? ""} ${msg.msgDate ?? ""}",
                                  style: TextStyle(
                                    color: isMe ? Colors.white70 : Colors.black54,
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  } else if (state is ChatDetailError) {
                    return Center(child: Text(state.error));
                  }
                  return const SizedBox();
                },
              ),
            ),
            _buildInput(context, user.donorId.toString()),
          ],
        ),
      ),
    );
  }

  Widget _buildInput(BuildContext context, String senderId) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _messageController,
                decoration: const InputDecoration(
                  hintText: "Type a message...",
                  border: InputBorder.none,
                ),
                maxLines: null,
              ),
            ),
            BlocBuilder<ChatDetailBloc, ChatDetailState>(
              builder: (context, state) {
                return IconButton(
                  icon: const Icon(Icons.send, color: Colors.red),
                  onPressed: () {
                    final text = _messageController.text.trim();
                    if (text.isNotEmpty) {
                      context.read<ChatDetailBloc>().add(SendChatMessage(
                            senderId: senderId,
                            receiverId: widget.receiverId,
                            msgText: text,
                          ));
                      _messageController.clear();
                    }
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
