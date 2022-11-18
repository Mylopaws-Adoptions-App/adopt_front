import 'package:flutter/material.dart';

import '../../Models/chat/ChatModel.dart';
import 'ChatUI/CustomCard.dart';

class ChatPage extends StatefulWidget {
  ChatPage({required this.chatmodels});
  final List<ChatModel> chatmodels;
  // final ChatModel sourchat;

  @override
  _ChatPageState createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: 20,
            child: SizedBox(
              child: Padding(
                padding: const EdgeInsets.only(top: 30.0, left: 20),
                child: Text(
                  'Chat',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 60.0),
            child: ListView.builder(
              itemCount: widget.chatmodels.length,
              itemBuilder: (contex, index) => CustomCard(
                chatModel: widget.chatmodels[index],
                // sourchat: widget.sourchat,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
