import 'package:chatapp/Models/message_Model.dart';
import 'package:flutter/material.dart';

class FriendChatBubble extends StatelessWidget {
  const FriendChatBubble({super.key, required this.text});
  final MessageModel text;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        padding: EdgeInsets.all(16),
        margin: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.lightBlueAccent,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
            bottomLeft: Radius.circular(20),
          ),
        ),
        child: Text(text.message, style: TextStyle(color: Colors.white)),
      ),
    );
  }
}
