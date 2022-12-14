import 'package:flutter/material.dart';
import 'package:keyboard_dismisser/keyboard_dismisser.dart';

import '../../Models/chat/ChatModel.dart';
import 'ChatUI/CustomCard.dart';

class ChatPage extends StatefulWidget {
  bool type;
  ChatPage({required this.chatmodels, required this.type});
  final List<ChatModel> chatmodels;
  // final ChatModel sourchat;

  @override
  _ChatPageState createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  @override
  Widget build(BuildContext context) {
    return KeyboardDismisser(
      child: Scaffold(
        body: Stack(
          children: [
            Positioned(
              child: SizedBox(
                child: Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Text(
                    'Chat',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 10.0),
              child: ListView.builder(
                itemCount: widget.chatmodels.length,
                itemBuilder: (contex, index) => CustomCard(
                  type: widget.type,
                  chatModel: widget.chatmodels[index],
                  // sourchat: widget.sourchat,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
