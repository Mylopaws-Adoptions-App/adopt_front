import 'dart:convert';

import 'package:flutter/material.dart';

import '../../Models/chat/ChatModel.dart';
import '../Chat/ChatPage.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import '../../Models/chat/ChatModel.dart';

class Chatscreen extends StatefulWidget {
  Chatscreen();

  @override
  _ChatscreenState createState() => _ChatscreenState();
}

class _ChatscreenState extends State<Chatscreen>
    with SingleTickerProviderStateMixin {
  List<ChatModel> chatmodel = [];
  bool isLoading = true;
  bool first = true;

  Future<void> getChat() async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: 'token');
    var headers = {'Authorization': 'token $token'};
    var request = http.MultipartRequest(
        'GET', Uri.parse('http://35.154.38.236:1337/api/chatroom/list'));

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    if (response.statusCode >= 200 && response.statusCode < 300) {
      print('got chat');
      var jsonResponse = await response.stream.bytesToString();
      var result = jsonDecode(jsonResponse);
      print(result["results"]);
      // print(result["results"][0]['static_id']);
      if (result['results'] != []) {
        for (int i = 0; i < result['count']; i++) {
          (result["results"][i]['last_message'] != null)
              ? chatmodel.add(ChatModel(
                  icon: result["results"][i]['user']['photo'][0]['path'],
                  chatname: result["results"][i]['user']['data']['1']['answer'],
                  name: result["results"][i]['user']['username'],
                  currentMessage: result["results"][i]['last_message']['text'],
                  roomId: result["results"][i]['static_id']))
              : chatmodel.add(ChatModel(
                  icon: result["results"][i]['user']['photo'][0]['path'],
                  chatname: result["results"][i]['user']['data']['1']['answer'],
                  name: result["results"][i]['user']['username'],
                  roomId: result["results"][i]['static_id']));
        }
        setState(() {
          isLoading = false;
        });
        print('chatmodel');
        // print(chatmodel[0]);
      }

      // return result;
    } else {
      print('chat failed');
      print(response.reasonPhrase);
    }
  }

  @override
  void initState() {
    super.initState();
    // getChat();
  }

  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 0), () async {
      if (first) {
        await getChat();
        setState(() {
          first = false;
        });
      }
    });
    return isLoading
        ? Center(
            child: CircularProgressIndicator(
            color: Color(0xff691A47),
          ))
        : Scaffold(
            body: ChatPage(
              chatmodels: chatmodel,
            ),
          );
  }
}
