import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:red_donor_info_flutter/core/util/user_cubit.dart';
import 'package:red_donor_info_flutter/features/chat/domain/repositories/message_repository.dart';
import 'package:red_donor_info_flutter/features/chat/presentation/bloc/message/MessageEvent.dart';
import 'package:red_donor_info_flutter/features/chat/presentation/bloc/message/message_bloc.dart';
import 'package:red_donor_info_flutter/features/chat/presentation/bloc/message/message_state.dart';

import 'package:red_donor_info_flutter/features/chat/presentation/screens/chat_detail_screen.dart';

class MessageScreen extends StatelessWidget {
  const MessageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserCubit, dynamic>(
      builder: (context, user) {
        final isLoggedIn = user != null;

        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.red,
            title: const Text("Message", style: TextStyle(color: Colors.white)),
            leading: const BackButton(color: Colors.white),
          ),
          body: isLoggedIn
              ? BlocProvider(
            create: (_) =>
            MessageBloc(MessageApiService())..add(LoadMessages(donorId: user.donorId.toString())),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: TextField(
                    readOnly: true,
                    decoration: InputDecoration(
                      hintText: "Search",
                      prefixIcon: Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.grey[100],
                      contentPadding: const EdgeInsets.symmetric(vertical: 0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: BlocBuilder<MessageBloc, MessageState>(
                    builder: (context, state) {
                      if (state is MessageLoading) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (state is MessageLoaded) {
                        return ListView.builder(
                          itemCount: state.messages.length,
                          itemBuilder: (context, index) {
                            final msg = state.messages[index];
                            return ListTile(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ChatDetailScreen(
                                      receiverId: msg.donorId.toString(),
                                      receiverName: msg.donorName.toString(),
                                      receiverProfilePic: msg.donorProfilePic,
                                    ),
                                  ),
                                );
                              },
                              leading: CircleAvatar(
                                backgroundImage: (msg.donorProfilePic != null && msg.donorProfilePic!.isNotEmpty)
                                    ? NetworkImage(msg.donorProfilePic.toString())
                                    : null,
                                child: (msg.donorProfilePic == null || msg.donorProfilePic!.isEmpty)
                                    ? const Icon(Icons.person, color: Colors.red)
                                    : null,
                              ),
                              title: Text(
                                msg.donorName.toString(),
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                              subtitle: Text(msg.msgText.toString()),
                              trailing: Text(msg.msgTime.toString()),
                            );
                          },
                        );
                      } else if (state is MessageError) {
                        return Center(child: Text(state.error));
                      } else {
                        return const SizedBox();
                      }
                    },
                  ),
                )
              ],
            ),
          )
              : Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Already have an account?",
                    style: TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, '/login');
                    },
                    child: const Text(
                      "Log In",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "New User?",
                    style: TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, '/signup');
                    },
                    child: const Text(
                      "Sign Up",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
