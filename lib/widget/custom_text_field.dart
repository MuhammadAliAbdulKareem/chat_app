import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../features/cubits/chat/chat_cubit.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.messages,
    required this.messageController,
    required ScrollController scrollController,
    required this.email,
  }) : _scrollController = scrollController;

  final CollectionReference<Object?> messages;
  final String? email;
  final TextEditingController messageController;
  final ScrollController _scrollController;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 12.0),
      child: TextField(
        // onChanged: (data) {
        //   textFormFieldMessage = data;
        // },
        onSubmitted: (data) {
          BlocProvider.of<ChatCubit>(context)
              .sendMessage(message: data, email: email!);
          messageController.clear();
          _scrollController.animateTo(
            _scrollController.position.minScrollExtent,
            duration: const Duration(
              milliseconds: 500,
            ),
            curve: Curves.fastOutSlowIn,
          );
        },
        style: const TextStyle(
          color: Color(0xff006D84),
        ),
        controller: messageController,
        decoration: InputDecoration(
          // filled: true,
          fillColor: Colors.transparent,
          hintText: 'Send Message',
          hintStyle: const TextStyle(
            color: Color(0xff006D84),
          ),
          suffixIcon: IconButton(
            onPressed: () {
              BlocProvider.of<ChatCubit>(context).sendMessage(
                message: messageController.text,
                email: email!,
              );
              messageController.clear();
              _scrollController.animateTo(
                _scrollController.position.minScrollExtent,
                duration: const Duration(
                  milliseconds: 500,
                ),
                curve: Curves.fastOutSlowIn,
              );
            },
            icon: const Icon(
              Icons.send,
              color: Color(0xff006D84),
            ),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: const BorderSide(
              color: Color(0xff006D84),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: const BorderSide(
              color: Color(0xff006D84),
            ),
          ),
        ),
      ),
    );
  }
}
