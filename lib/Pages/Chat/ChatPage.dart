import 'package:flutter/material.dart';
import '../../Models/chat/ChatModel.dart';
import '../../app/reusable/generated_scaffold.dart';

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
    return appScaffold(
      body: Stack(
        children: [


        ],
      ),
    );
  }
}
