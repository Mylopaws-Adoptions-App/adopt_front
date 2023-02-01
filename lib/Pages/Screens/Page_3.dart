import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:keyboard_dismisser/keyboard_dismisser.dart';

import '../../Models/chat/ChatModel.dart';
import '../../const.dart';
import '../Chat/ChatPage.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import '../../Models/chat/ChatModel.dart';

class Chatscreen extends StatefulWidget {
  final bool type;
  Chatscreen(this.type);

  @override
  _ChatscreenState createState() => _ChatscreenState();
}

class _ChatscreenState extends State<Chatscreen>
    with SingleTickerProviderStateMixin {
  List<ChatModel> chatmodel = [];
  List like = [];
  bool isLoading = true;
  bool first = true;

  Future<void> getLiked() async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: 'token');
    var headers = {'Authorization': 'token $token'};
    var request = http.MultipartRequest(
        'GET', Uri.parse('${Constants.baseUrl}/api/liked_people/'));

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    if (response.statusCode >= 200 && response.statusCode < 300) {
      print('got liked');
      // print(await response.stream.bytesToString());
      var jsonResponse = await response.stream.bytesToString();
      var result = jsonDecode(jsonResponse);
      bool present = false;
      for (int i = 0; i < result.length; i++) {
        // print(result[i]['id']);

        like.add(result[i]);
      }
      print(like.length);
    } else {
      print(response.reasonPhrase);
    }
  }

  Future<void> getChat() async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: 'token');
    var headers = {'Authorization': 'token $token'};
    var request = http.MultipartRequest(
        'GET', Uri.parse('${Constants.baseUrl}/api/chatroom/list'));

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    if (response.statusCode >= 200 && response.statusCode < 300) {
      print('got chat');
      var jsonResponse = await response.stream.bytesToString();
      var result = jsonDecode(jsonResponse);
      print(widget.type);
      print(result["results"][0]);
      print(result["results"][0]['user']);
      // print(result["results"][0]['user']['rescued_pets'][2]);
      // print(result["results"][0]['static_id']);
      if (result['results'] != []) {
        for (int i = 0; i < result['count']; i++) {
          (result["results"][i]['last_message'] != null)
              ? chatmodel.add(ChatModel(
                  id: result["results"][i]['user']['id'],
                  icon: result["results"][i]['user']['photo'][0]['path'],
                  name: result["results"][i]['user']['data']['1']['answer'],
                  currentMessage: result["results"][i]['last_message']['text'],
                  roomId: result["results"][i]['static_id']))
              : chatmodel.add(ChatModel(
                  id: result["results"][i]['user']['id'],
                  icon: result["results"][i]['user']['photo'][0]['path'],
                  name: result["results"][i]['user']['data']['1']['answer'],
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
    getLiked();
  }

  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 0), () async {
      if (first) {
        await getChat();
        first = false;
      }
    });
    return isLoading
        ? Center(
            child: CircularProgressIndicator(
            color: Color(0xff691A47),
          ))
        : KeyboardDismisser(
            child: Scaffold(
              body: Stack(
                children: [
                  Positioned(
                      child: Padding(
                    padding:
                        const EdgeInsets.only(top: 30.0, left: 18, right: 18),
                    child: SizedBox(
                      height: 270,
                      width: MediaQuery.of(context).size.width,
                      child: Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(25),
                            color: Color(0xff691A47)),
                        child: Stack(
                          children: [
                            Positioned(
                              top: 30,
                              left: MediaQuery.of(context).size.width * 0.31,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'Liked you !',
                                    style: TextStyle(
                                        fontFamily: "Inter",
                                        fontSize: 24,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white),
                                  )
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 60.0),
                              child: like.length > 0
                                  ? ListView.builder(
                                      scrollDirection: Axis.vertical,
                                      itemCount: like.length,
                                      itemBuilder: (contex, index) => Padding(
                                            padding: const EdgeInsets.only(
                                                left: 32.0,
                                                right: 10,
                                                bottom: 20),
                                            child: Container(
                                              child: Row(
                                                children: [
                                                  CircleAvatar(
                                                    backgroundImage: Image
                                                            .network(like[index]
                                                                    ["photo"][0]
                                                                ["path"])
                                                        .image,
                                                    radius: 30,
                                                    backgroundColor:
                                                        Colors.blueGrey,
                                                  ),
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            left: 16.0),
                                                    child: widget.type
                                                        ? Text(
                                                            like[index]["data"]
                                                                ["1"]["answer"],
                                                            style: TextStyle(
                                                                fontFamily:
                                                                    "Inter",
                                                                fontSize: 16,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
                                                                color: Colors
                                                                    .white),
                                                          )
                                                        : Text(
                                                            like[index]["data"]
                                                                ["6"]["answer"],
                                                            style: TextStyle(
                                                                fontFamily:
                                                                    "Inter",
                                                                fontSize: 16,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
                                                                color: Colors
                                                                    .white),
                                                          ),
                                                  )
                                                ],
                                              ),
                                            ),
                                          ))
                                  : Center(
                                      child: Text(
                                        'No Likes Yet',
                                        style: TextStyle(
                                            fontSize: 24,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.white),
                                      ),
                                    ),
                            )
                          ],
                        ),
                      ),
                    ),
                  )),
                  Positioned(
                    top: 20,
                    child: SizedBox(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 300.0, left: 20),
                        child: Text(
                          'Your Matches !',
                          style: TextStyle(
                              fontSize: 24, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ),
                  chatmodel.length > 0
                      ? Padding(
                          padding: const EdgeInsets.only(top: 330.0),
                          child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: chatmodel.length,
                              itemBuilder: (contex, index) => Padding(
                                    padding: const EdgeInsets.only(
                                        left: 15.0, right: 10, top: 30),
                                    child: Container(
                                      child: Column(
                                        children: [
                                          CircleAvatar(
                                            backgroundImage: Image.network(
                                                    '${chatmodel[index].icon}')
                                                .image,
                                            radius: 50,
                                            backgroundColor: Colors.blueGrey,
                                          ),
                                          Padding(
                                            padding:
                                                const EdgeInsets.only(top: 8.0),
                                            child: Text(
                                              chatmodel[index].name,
                                              style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  )),
                        )
                      : Padding(
                          padding: EdgeInsets.only(
                              top: 430.0,
                              left: MediaQuery.of(context).size.width * 0.33),
                          child: Text(
                            'No Matches Yet',
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.w600),
                          ),
                        ),
                  Padding(
                    padding: const EdgeInsets.only(top: 520.0),
                    child: ChatPage(
                      type: widget.type,
                      chatmodels: chatmodel,
                    ),
                  ),
                ],
              ),
            ),
          );
  }
}
