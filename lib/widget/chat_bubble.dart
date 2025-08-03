import 'package:flutter/material.dart';
import '../constants.dart';
import '../models/message.dart';

class ChatBubble extends StatelessWidget {
  const ChatBubble({super.key, required this.message, required this.isFriend});
  final MessageModel message;
  final bool isFriend;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isFriend ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(22.0),
            topRight: const Radius.circular(22.0),
            bottomLeft: isFriend
                ? const Radius.circular(22.0)
                : const Radius.circular(0),
            bottomRight: isFriend
                ? const Radius.circular(0)
                : const Radius.circular(22.0),
          ),
          color: isFriend ? const Color(0xff006D84) : kPrimaryColor,
        ),
        child: Text(
          message.message,
          style: const TextStyle(
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
