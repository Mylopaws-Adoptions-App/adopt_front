import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:keyboard_dismisser/keyboard_dismisser.dart';

import '../../Models/chat/ChatModel.dart';
import '../../const.dart';
import '../Chat/IndividualChat.dart';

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
      print(result["results"]);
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
    if (first) {
      fetchChat();
      first = false;
      setState(() {});
    }

    getLiked();
  }

  fetchChat() async {
    await getChat();
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Center(
          child: CircularProgressIndicator(
        color: Color(0xff691A47),
      ));
    } else {
      return KeyboardDismisser(
        child: Scaffold(
          body: SingleChildScrollView(
            child: Container(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 10,
                    ),
                    Container(
                      height: MediaQuery.of(context).size.height / 2.8,
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(25),
                          color: Color(0xff691A47)),
                      child: Column(
                        children: [
                          SizedBox(
                            height: 30,
                          ),
                          Text(
                            'Liked you !',
                            style: TextStyle(
                                fontFamily: "Inter",
                                fontSize: 24,
                                fontWeight: FontWeight.w600,
                                color: Colors.white),
                          ),
                          SizedBox(
                            height: like.length > 0 ? 20 : 70,
                          ),
                          like.length > 0
                              ? Expanded(
                                  child: ListView.builder(

                                      scrollDirection: Axis.vertical,
                                      itemCount: like.length,
                                      itemBuilder: (contex, index) => Container(
                                            child: Row(
                                              children: [
                                                CircleAvatar(
                                                  backgroundImage: Image.network(
                                                          like[index]["photo"][0]
                                                              ["path"])
                                                      .image,
                                                  radius: 30,
                                                  backgroundColor:
                                                      Colors.blueGrey,
                                                ),
                                                Padding(
                                                  padding: const EdgeInsets.only(
                                                      left: 16.0),
                                                  child: widget.type
                                                      ? Text(
                                                          like[index]["data"]["1"]
                                                              ["answer"],
                                                          style: TextStyle(
                                                              fontFamily: "Inter",
                                                              fontSize: 16,
                                                              fontWeight:
                                                                  FontWeight.w400,
                                                              color:
                                                                  Colors.white),
                                                        )
                                                      : Text(
                                                          like[index]["data"]["6"]
                                                              ["answer"],
                                                          style: TextStyle(
                                                              fontFamily: "Inter",
                                                              fontSize: 16,
                                                              fontWeight:
                                                                  FontWeight.w400,
                                                              color:
                                                                  Colors.white),
                                                        ),
                                                )
                                              ],
                                            ),
                                          )),
                                )
                              : Center(
                                  child: Text(
                                    'No Likes Yet',
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        letterSpacing: 0.5,
                                        color: Colors.white.withOpacity(0.2)),
                                  ),
                                )
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    SizedBox(
                      child: Text(
                        'Your Matches !',
                        style:
                            TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
                      ),
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    chatmodel.length > 0
                        ? Container(
                            height: 100,
                            child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: chatmodel.length,
                                itemBuilder: (contex, index) => Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        CircleAvatar(
                                          backgroundImage: Image.network(
                                                  '${chatmodel[index].icon}')
                                              .image,
                                          radius: 30,
                                          backgroundColor: Colors.blueGrey,
                                        ),
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(top: 8.0,left: 5),
                                          child: Text(
                                            chatmodel[index].name,
                                            maxLines: 1,
                                            overflow: TextOverflow.clip,
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        )
                                      ],
                                    )),
                          )
                        : Text(
                            'No Matches Yet',
                            style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                letterSpacing: 0.5,
                                color: Colors.black.withOpacity(0.2)),
                          ),
                    SizedBox(
                      height: 30,
                    ),
                    Text(
                      'Chat',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: chatmodel.length,
                      itemBuilder: (contex, index) => Padding(
                        padding: const EdgeInsets.only(top: 10.0),
                        child: InkWell(
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (contex) => IndividualPage(
                                          type: widget.type,
                                          chatModel: chatmodel[index],
                                          // sourchat: sourchat,
                                        )));
                          },
                          child: ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: CircleAvatar(
                              backgroundImage:
                                  Image.network('${chatmodel[index].icon}').image,
                              radius: 30,
                              backgroundColor: Colors.blueGrey,
                            ),
                            title: Text(
                              chatmodel[index].name,
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            subtitle: (chatmodel[index].currentMessage != null)
                                ? SizedBox(
                                    width: MediaQuery.of(context).size.width,
                                    child: Text(
                                      chatmodel[index].currentMessage!,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w400),
                                    ),
                                  )
                                : Container(),
                            // trailing: Text(chatModel.time!),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }
  }
}
