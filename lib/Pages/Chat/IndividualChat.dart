// import 'dart:html';
//import 'dart:io';

import 'dart:convert';

import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
// import 'package:web_socket_channel/web_socket_channel.dart';

import '../../Models/chat/ChatModel.dart';
import '../../Models/chat/MessageModel.dart';
import 'ChatUI/OwnMessage.dart';
import 'ChatUI/ReplyCard.dart';

import 'package:web_socket_channel/io.dart';
// import 'package:socket_io_client/socket_io_client.dart' as IO;

class IndividualPage extends StatefulWidget {
  IndividualPage({required this.chatModel});
  final ChatModel chatModel;
  // final ChatModel sourchat;

  @override
  _IndividualPageState createState() => _IndividualPageState();
}

class _IndividualPageState extends State<IndividualPage> {
  bool show = false;
  FocusNode focusNode = FocusNode();
  bool sendButton = false;
  List<MessageModel> messages = [];

  List<MessageModel> messages2 = [];
  TextEditingController _controller = TextEditingController();
  ScrollController _scrollController = ScrollController();
  late IOWebSocketChannel channel;
  late Stream BroadcastStream;
  bool isLoaded = true;
  bool first = true;
  // IO.Socket socket;
  @override
  void initState() {
    super.initState();
    focusNode.addListener(() {
      if (focusNode.hasFocus) {
        setState(() {
          show = false;
        });
      }
    });
  }

  void getPrevMessage() async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: 'token');
    var headers = {'Authorization': 'token $token'};
    var request = http.MultipartRequest(
        'GET', Uri.parse('http://35.154.38.236:1337/api/chatroom/'));
    request.fields.addAll({'chatroom_id': '${widget.chatModel.roomId}'});

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    if (response.statusCode >= 200 && response.statusCode < 300) {
      var jsonResponse = await response.stream.bytesToString();
      var finalJson = jsonDecode(jsonResponse);
      // print(finalJson);
      // print(finalJson['messages'][0]['user']);

      // print(finalJson['messages'].length);
      if (finalJson['messages'].length > 0) {
        for (int i = 0; i < finalJson['messages'].length; i++) {
          if (finalJson['messages'][i]['user'].toString() ==
              widget.chatModel.name.toString()) {
            setMessage(
                'destin',
                finalJson['messages'][i]['text'].toString(),
                finalJson['messages'][i]['created_at']
                    .toString()
                    .substring(11, 16));
          } else {
            setMessage(
                'source',
                finalJson['messages'][i]['text'].toString(),
                finalJson['messages'][i]['created_at']
                    .toString()
                    .substring(11, 16));
          }
        }
        var rev = List<MessageModel>.from(messages.reversed);
        messages = rev;
      }
    } else {
      print(response.reasonPhrase);
    }
  }

  void connect() async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: 'token');
    channel = IOWebSocketChannel.connect(
        Uri.parse(
            'ws://35.154.38.236:1337/ws/chatroom/detail/${widget.chatModel.roomId}/'),
        headers: {"Authorization": "token $token"});
    setState(() {
      isLoaded = false;
    });
    channel.stream.listen((event) {
      var jsonResponse = jsonDecode(event);
      if (jsonResponse['message']['user'].toString() ==
          widget.chatModel.name.toString()) {
        setMessage('destin', jsonResponse['message']['text'].toString(),
            jsonResponse['message']['created_at'].toString().substring(11, 16));
      }

      _scrollController.animateTo(_scrollController.position.maxScrollExtent,
          duration: Duration(milliseconds: 300), curve: Curves.easeOut);
    });
  }

  void sendMessage(String message) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: 'token');
    var headers = {'Authorization': 'token $token'};
    var request = http.MultipartRequest(
        'POST',
        Uri.parse(
            'http://35.154.38.236:1337/api/chatroom/message/${widget.chatModel.roomId}/'));
    request.fields.addAll({'text': message});

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    if (response.statusCode >= 200 && response.statusCode < 300) {
      print(await response.stream.bytesToString());
      setMessage(
          "source", message, DateTime.now().toString().substring(10, 16));
    } else {
      print(response.reasonPhrase);
    }
  }

  void setMessage(String type, String message, String time) {
    MessageModel messageModel =
        MessageModel(type: type, message: message, time: time);
    print(messages);

    setState(() {
      messages.add(messageModel);
    });

    _scrollController.animateTo(_scrollController.position.maxScrollExtent,
        duration: Duration(milliseconds: 300), curve: Curves.easeOut);
  }

  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 0), () async {
      if (first) {
        getPrevMessage();
        connect();
        setState(() {
          first = false;
        });
      }
    });
    return isLoaded
        ? CircularProgressIndicator()
        : Stack(
            children: [
              Scaffold(
                backgroundColor: Colors.white,
                appBar: PreferredSize(
                  preferredSize: Size.fromHeight(60),
                  child: AppBar(
                    elevation: 0,
                    backgroundColor: Colors.white,
                    leadingWidth: 70,
                    titleSpacing: 0,
                    leading: InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.arrow_back,
                            size: 24,
                            color: Colors.black,
                          ),
                          SizedBox(
                            width: 2,
                          ),
                          CircleAvatar(
                            backgroundImage:
                                Image.network(widget.chatModel.icon!).image,
                            radius: 20,
                            backgroundColor: Colors.blueGrey,
                          ),
                        ],
                      ),
                    ),
                    title: InkWell(
                      onTap: () {},
                      child: Container(
                        margin: EdgeInsets.all(6),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.chatModel.chatname,
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black),
                            ),
                          ],
                        ),
                      ),
                    ),
                    actions: [
                      // IconButton(icon: Icon(Icons.videocam), onPressed: () {}),
                      // IconButton(icon: Icon(Icons.call), onPressed: () {}),
                      // PopupMenuButton<String>(
                      //   padding: EdgeInsets.all(0),
                      //   onSelected: (value) {
                      //     print(value);
                      //   },
                      //   itemBuilder: (BuildContext contesxt) {
                      //     return [
                      //       PopupMenuItem(
                      //         child: Text("View Contact"),
                      //         value: "View Contact",
                      //       ),
                      //       PopupMenuItem(
                      //         child: Text("Media, links, and docs"),
                      //         value: "Media, links, and docs",
                      //       ),
                      //       PopupMenuItem(
                      //         child: Text("Whatsapp Web"),
                      //         value: "Whatsapp Web",
                      //       ),
                      //       PopupMenuItem(
                      //         child: Text("Search"),
                      //         value: "Search",
                      //       ),
                      //       PopupMenuItem(
                      //         child: Text("Mute Notification"),
                      //         value: "Mute Notification",
                      //       ),
                      //       PopupMenuItem(
                      //         child: Text("Wallpaper"),
                      //         value: "Wallpaper",
                      //       ),
                      //     ];
                      //   },
                      // ),
                    ],
                  ),
                ),
                body: Container(
                  height: MediaQuery.of(context).size.height,
                  width: MediaQuery.of(context).size.width,
                  child: WillPopScope(
                    child: Column(
                      children: [
                        Expanded(
                          // height: MediaQuery.of(context).size.height - 150,
                          child: ListView.builder(
                            shrinkWrap: true,
                            controller: _scrollController,
                            itemCount: messages.length + 1,
                            itemBuilder: (context, index) {
                              if (index == messages.length) {
                                return Container(
                                  height: 70,
                                );
                              }
                              if (messages[index].type == "source") {
                                return OwnMessageCard(
                                  message: messages[index].message,
                                  time: messages[index].time,
                                );
                              } else {
                                return ReplyCard(
                                  message: messages[index].message,
                                  time: messages[index].time,
                                );
                              }
                            },
                          ),
                        ),
                        Align(
                          alignment: Alignment.bottomCenter,
                          child: Container(
                            height: 70,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      width: MediaQuery.of(context).size.width -
                                          60,
                                      child: Card(
                                        color: Color(0xffF2F2F2),
                                        margin: EdgeInsets.only(
                                            left: 10, right: 2, bottom: 5),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),
                                        child: TextFormField(
                                          cursorColor: Color(0xff999999),
                                          controller: _controller,
                                          focusNode: focusNode,
                                          textAlignVertical:
                                              TextAlignVertical.center,
                                          keyboardType: TextInputType.multiline,
                                          maxLines: 3,
                                          minLines: 1,
                                          onChanged: (value) {
                                            if (value.length > 0) {
                                              setState(() {
                                                sendButton = true;
                                              });
                                            } else {
                                              setState(() {
                                                sendButton = false;
                                              });
                                            }
                                          },
                                          decoration: InputDecoration(
                                            border: InputBorder.none,
                                            hintText: "Type a message",
                                            hintStyle:
                                                TextStyle(color: Colors.grey),
                                            prefixIcon: IconButton(
                                              color: Color(0xff999999),
                                              icon: Icon(show
                                                  ? Icons.keyboard
                                                  : Icons.keyboard),
                                              onPressed: () {
                                                if (!show) {
                                                  focusNode.unfocus();
                                                  focusNode.canRequestFocus =
                                                      false;
                                                  emojiSelect();
                                                }
                                                setState(() {
                                                  show = !show;
                                                });
                                              },
                                            ),
                                            suffixIcon: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                IconButton(
                                                  icon: Icon(Icons.attach_file),
                                                  color: Color(0xff999999),
                                                  onPressed: () {
                                                    showModalBottomSheet(
                                                        backgroundColor:
                                                            Colors.transparent,
                                                        context: context,
                                                        builder: (builder) =>
                                                            bottomSheet());
                                                  },
                                                ),
                                                // IconButton(
                                                //   icon: Icon(Icons.camera_alt),
                                                //   onPressed: () {
                                                //     // Navigator.push(
                                                //     //     context,
                                                //     //     MaterialPageRoute(
                                                //     //         builder: (builder) =>
                                                //     //             CameraApp()));
                                                //   },
                                                // ),
                                              ],
                                            ),
                                            contentPadding: EdgeInsets.all(5),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        bottom: 8,
                                        right: 2,
                                        left: 2,
                                      ),
                                      child: CircleAvatar(
                                        radius: 25,
                                        backgroundColor: Color(0xFF691A47),
                                        child: IconButton(
                                          icon: Icon(
                                            sendButton
                                                ? Icons.send
                                                : Icons.send,
                                            color: Colors.white,
                                          ),
                                          onPressed: () {
                                            if (sendButton) {
                                              _scrollController.animateTo(
                                                  _scrollController
                                                      .position.maxScrollExtent,
                                                  duration: Duration(
                                                      milliseconds: 300),
                                                  curve: Curves.easeOut);
                                              sendMessage(_controller.text);
                                              _controller.clear();
                                              setState(() {
                                                sendButton = false;
                                              });
                                            }
                                          },
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    onWillPop: () {
                      if (show) {
                        setState(() {
                          show = false;
                        });
                      } else {
                        Navigator.pop(context);
                      }
                      return Future.value(false);
                    },
                  ),
                ),
              ),
            ],
          );
  }

  Widget bottomSheet() {
    return Container(
      height: 278,
      width: MediaQuery.of(context).size.width,
      child: Card(
        margin: const EdgeInsets.all(18.0),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  iconCreation(
                      Icons.insert_drive_file, Colors.indigo, "Document"),
                  SizedBox(
                    width: 40,
                  ),
                  iconCreation(Icons.camera_alt, Colors.pink, "Camera"),
                  SizedBox(
                    width: 40,
                  ),
                  iconCreation(Icons.insert_photo, Colors.purple, "Gallery"),
                ],
              ),
              SizedBox(
                height: 30,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  iconCreation(Icons.headset, Colors.orange, "Audio"),
                  SizedBox(
                    width: 40,
                  ),
                  iconCreation(Icons.location_pin, Colors.teal, "Location"),
                  SizedBox(
                    width: 40,
                  ),
                  iconCreation(Icons.person, Colors.blue, "Contact"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget iconCreation(IconData icons, Color color, String text) {
    return InkWell(
      onTap: () {},
      child: Column(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: color,
            child: Icon(
              icons,
              // semanticLabel: "Help",
              size: 29,
              color: Colors.white,
            ),
          ),
          SizedBox(
            height: 5,
          ),
          Text(
            text,
            style: TextStyle(
              fontSize: 12,
              // fontWeight: FontWeight.w100,
            ),
          )
        ],
      ),
    );
  }

  Widget emojiSelect() {
    return EmojiPicker(
        config: Config(
          columns: 7,
        ),
        onEmojiSelected: (emoji, category) {
          print(emoji);
          setState(() {
            _controller.text = _controller.text + emoji.toString();
          });
        });
  }
}
