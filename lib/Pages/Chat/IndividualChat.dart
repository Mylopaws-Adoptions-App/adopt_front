// import 'dart:html';
//import 'dart:io';

import 'dart:convert';

import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:keyboard_dismisser/keyboard_dismisser.dart';
import 'package:mylos_adoption_app/Pages/Chat/ChatUI/SuggestionsCard.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:web_socket_channel/io.dart';

// import 'package:web_socket_channel/web_socket_channel.dart';

import '../../Models/chat/ChatModel.dart';
import '../../Models/chat/MessageModel.dart';
import '../../const.dart';
import 'ChatUI/OwnMessage.dart';
import 'ChatUI/ReplyCard.dart';
// import 'package:socket_io_client/socket_io_client.dart' as IO;

class IndividualPage extends StatefulWidget {
  bool type;

  IndividualPage({required this.chatModel, required this.type});

  final ChatModel chatModel;

  // final ChatModel sourchat;

  @override
  _IndividualPageState createState() => _IndividualPageState();
}

class _IndividualPageState extends State<IndividualPage> {
  bool isC1 = false;
  late String send;
  late String image;
  String image1 = '';
  final ImagePicker _picker = ImagePicker();
  bool show = false;
  FocusNode focusNode = FocusNode();
  bool sendButton = false;
  List<MessageModel> messages = [];
  late List<String> petnames = [];

  List<MessageModel> messages2 = [];
  TextEditingController _controller = TextEditingController();
  ScrollController _scrollController = ScrollController();
  late IOWebSocketChannel channel;
  late Stream BroadcastStream;
  bool isLoaded = true;
  bool first = true;
  late List<String> chatSuggestionsList = [];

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

  void getSuggestions() async {
    var request = http.MultipartRequest(
        'GET', Uri.parse('${Constants.baseUrl}/api/suggestion/'));
    String job = widget.type ? 'Rescuer' : 'Adopter';
    print(job);

    request.fields.addAll({'job': '$job'});

    http.StreamedResponse response = await request.send();

    if (response.statusCode == 200) {
      var jsonResponse = await response.stream.bytesToString();
      var finalJson = jsonDecode(jsonResponse);
      print('chat message');
      print(finalJson);
      for (int i = 0; i < finalJson['message'].length; i++) {
        chatSuggestionsList.add(finalJson['message'][i]);
      }
    } else {
      print(response.reasonPhrase);
    }
  }

  void getPrevMessage() async {
    SharedPreferences storage = await SharedPreferences.getInstance();
    var token = await storage.getString('token');
    var headers = {'Authorization': 'token $token'};
    var request = http.MultipartRequest(
        'GET', Uri.parse('${Constants.baseUrl}/api/chatroom/'));
    request.fields.addAll({'chatroom_id': '${widget.chatModel.roomId}'});

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    if (response.statusCode >= 200 && response.statusCode < 300) {
      var jsonResponse = await response.stream.bytesToString();
      var finalJson = jsonDecode(jsonResponse);
      print(finalJson);
      print('here');
      print(finalJson);
      print('here2');
      print(finalJson['pets']);

      print(finalJson['messages'].length);
      if (finalJson['pets'].length > 0) {
        for (int i = 0; i < finalJson['pets'].length; i++) {
          petnames.add(finalJson['pets'][i]['data']['6']['answer']);
        }
      }
      if (finalJson['messages'].length > 0) {
        for (int i = 0; i < finalJson['messages'].length; i++) {
          if (finalJson['messages'][i]['name'].toString() ==
              widget.chatModel.name.toString()) {
            if (finalJson['messages'][i]['text'] != null) {
              setMessage(
                  'destin',
                  finalJson['messages'][i]['text'].toString(),
                  finalJson['messages'][i]['created_at']
                      .toString()
                      .substring(11, 16),
                  false);
            } else {
              setImgMessage(
                  'destin',
                  finalJson['messages'][i]['created_at']
                      .toString()
                      .substring(11, 16),
                  finalJson['messages'][i]['image'].toString(),
                  true);
            }
          } else {
            if (finalJson['messages'][i]['text'] != null) {
              setMessage(
                  'source',
                  finalJson['messages'][i]['text'].toString(),
                  finalJson['messages'][i]['created_at']
                      .toString()
                      .substring(11, 16),
                  false);
            } else {
              setImgMessage(
                  'source',
                  finalJson['messages'][i]['created_at']
                      .toString()
                      .substring(11, 16),
                  finalJson['messages'][i]['image'].toString(),
                  true);
            }
          }
        }
        var rev = List<MessageModel>.from(messages.reversed);
        messages = rev;
        if (_scrollController.hasClients) {
          // _scrollController.jumpTo(_scrollController.position.);
          _scrollController.animateTo(
              _scrollController.position.maxScrollExtent,
              duration: Duration(milliseconds: 300),
              curve: Curves.easeOut);
        }
      }
    } else {
      print(response.reasonPhrase);
    }
  }

  void connect() async {
    SharedPreferences storage = await SharedPreferences.getInstance();
    var token = await storage.getString('token');
    print(widget.chatModel.roomId);
    channel = IOWebSocketChannel.connect(
        Uri.parse(
            '${Constants.websocket}/chatroom/detail/${widget.chatModel.roomId}/'),
        headers: {"Authorization": "token $token"});
    setState(() {
      isLoaded = false;
    });
    print('connected web');
    print(channel);
    print(widget.chatModel.roomId);
    channel.stream.listen((event) {
      print('got message');
      var jsonResponse = jsonDecode(event);
      print(jsonResponse);
      if (jsonResponse['message']['name'].toString() ==
          widget.chatModel.name.toString()) {
        if (jsonResponse['message']['text'] != null) {
          setMessage(
              'destin',
              jsonResponse['message']['text'].toString(),
              jsonResponse['message']['created_at']
                  .toString()
                  .substring(11, 16),
              false);
        } else {
          setImgMessage(
              'destin',
              jsonResponse['message']['created_at']
                  .toString()
                  .substring(11, 16),
              jsonResponse['message']['image'].toString(),
              true);
        }
        setState(() {});
      }
      if (_scrollController.hasClients) {
        _scrollController.animateTo(_scrollController.position.maxScrollExtent,
            duration: Duration(milliseconds: 300), curve: Curves.easeOut);
      }
    });
  }

  void sendMessage(bool type, String message) async {
    SharedPreferences storage = await SharedPreferences.getInstance();
    var token = await storage.getString('token');
    var headers = {'Authorization': 'token $token'};
    var request = http.MultipartRequest(
        'POST',
        Uri.parse(
            '${Constants.baseUrl}/api/chatroom/message/${widget.chatModel.roomId}/'));
    if (type) {
      request.files.add(await http.MultipartFile.fromPath('image', message));
    } else {
      request.fields.addAll({'text': message});
    }

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    if (response.statusCode >= 200 && response.statusCode < 300) {
      print(await response.stream.bytesToString());
      if (type) {
        setImgMessage('source', DateTime.now().toString().substring(10, 16),
            message, false);
      } else {
        setMessage("source", message,
            DateTime.now().toString().substring(10, 16), false);
      }
    } else {
      print(response.reasonPhrase);
    }
  }

  void setMessage(String type, String message, String time, bool netwrork) {
    MessageModel messageModel = MessageModel(
        type: type, message: message, time: time, netwrok: netwrork);
    print(messages);

    setState(() {
      messages.add(messageModel);
    });

    if (_scrollController.hasClients) {
      _scrollController.animateTo(_scrollController.position.maxScrollExtent,
          duration: Duration(milliseconds: 300), curve: Curves.easeOut);
    }
  }

  void setImgMessage(String type, String time, String image, bool netwrok) {
    MessageModel messageModel =
        MessageModel(type: type, time: time, image: image, netwrok: netwrok);
    print(messages);

    setState(() {
      messages.add(messageModel);
    });

    if (_scrollController.hasClients) {
      _scrollController.animateTo(_scrollController.position.maxScrollExtent,
          duration: Duration(milliseconds: 300), curve: Curves.easeOut);
    }
  }

  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 0), () async {
      if (first) {
        getSuggestions();
        getPrevMessage();
        connect();
        setState(() {
          first = false;
        });
      }
    });
    return isLoaded
        ? CircularProgressIndicator()
        : KeyboardDismisser(
            child: Scaffold(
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
                              Image.network('${widget.chatModel.icon}').image,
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
                            '${widget.chatModel.name} ${petnames}',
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
                    InkWell(
                      onTap: () async {
                        var whatsappUrl = "whatsapp://send?phone=+919036608453" +
                            "&text=${Uri.encodeComponent('Hi, I would like to enquire about Mylopaws services')}";
                        try {
                          launch(whatsappUrl);
                        } catch (e) {
                          //To handle error and display error message
                          print(e);
                          print('error');
                        }
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(
                            top: 8.0, right: 15, bottom: 10),
                        child: SizedBox(
                            width: 25,
                            child: Image.asset('images/whatsapp.png')),
                      ),
                    )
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
                            if (messages[index].message != null) {
                              if (messages[index].type == "source") {
                                return OwnMessageCard(
                                  network: messages[index].netwrok,
                                  message: messages[index].message!,
                                  time: messages[index].time,
                                );
                              } else {
                                return ReplyCard(
                                  message: messages[index].message!,
                                  time: messages[index].time,
                                );
                              }
                            } else {
                              if (messages[index].type == "source") {
                                return OwnMessageCard(
                                  network: messages[index].netwrok,
                                  image: messages[index].image!,
                                  time: messages[index].time,
                                );
                              } else {
                                return ReplyCard(
                                  image: messages[index].image!,
                                  time: messages[index].time,
                                );
                              }
                            }
                          },
                        ),
                      ),

                      (chatSuggestionsList.isNotEmpty)
                          ? Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(
                                          left: (159 / 390) *
                                              MediaQuery.of(context)
                                                  .size
                                                  .width),
                                      child: Text(
                                        'Suggestions',
                                        style: TextStyle(
                                            color:
                                                Color.fromRGBO(105, 26, 71, 1),
                                            fontFamily: 'Inter',
                                            fontSize: 12,
                                            letterSpacing:
                                                0 /*percentages not used in flutter. defaulting to zero*/,
                                            fontWeight: FontWeight.normal,
                                            height: 1),
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                          right: (10 / 390) *
                                              MediaQuery.of(context)
                                                  .size
                                                  .width),
                                      child: IconButton(
                                          onPressed: () {
                                            setState(() {
                                              chatSuggestionsList = [];
                                            });
                                          },
                                          icon: Icon(
                                            Icons.close,
                                            size: 18,
                                            color:
                                                Color.fromRGBO(105, 26, 71, 1),
                                          )),
                                    )
                                  ],
                                ),
                                Container(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 8),
                                    height: 95,
                                    width: MediaQuery.of(context).size.width,
                                    child: Center(
                                      child: ListView.builder(
                                        physics: BouncingScrollPhysics(),
                                        scrollDirection: Axis.horizontal,
                                        itemBuilder:
                                            (BuildContext context, int index) {
                                          return SuggestionsCard(
                                              text: chatSuggestionsList[index],
                                              function: suggestionsTextFunction,
                                              index: index);
                                        },
                                        itemCount: chatSuggestionsList.length,
                                      ),
                                    ))
                              ],
                            )
                          : Container(),
                      // Figma Flutter Generator Frame319Widget - FRAME - HORIZONTAL

                      Align(
                        alignment: Alignment.bottomCenter,
                        child: Container(
                          height: 70,
                          child: Row(
                            children: [
                              Container(
                                width: MediaQuery.of(context).size.width - 60,
                                child: Card(
                                  color: Color(0xffF2F2F2),
                                  margin: EdgeInsets.only(
                                      left: 10, right: 2, bottom: 5),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: TextFormField(
                                    cursorColor: Color(0xff999999),
                                    controller: _controller,
                                    focusNode: focusNode,
                                    textAlignVertical: TextAlignVertical.center,
                                    keyboardType: TextInputType.multiline,
                                    maxLines: 5,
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
                                      hintText: !isC1
                                          ? "Type a message"
                                          : "Image Selected",
                                      hintStyle: TextStyle(color: Colors.grey),
                                      prefixIcon: IconButton(
                                        color: Color(0xff999999),
                                        icon: Icon(show
                                            ? Icons.keyboard
                                            : Icons.keyboard),
                                        onPressed: () {
                                          if (!show) {
                                            focusNode.unfocus();
                                            focusNode.canRequestFocus = false;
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
                                            icon: Icon(Icons.image),
                                            color: Color(0xff999999),
                                            onPressed: () async {
                                              final XFile? photo =
                                                  await _picker.pickImage(
                                                      source:
                                                          ImageSource.gallery);
                                              image = photo!.path;
                                              final String path =
                                                  (await getApplicationDocumentsDirectory())
                                                      .path;
                                              final fileName =
                                                  (image.split('/').last);
                                              await photo
                                                  .saveTo('$path/$fileName');
                                              setState(() {
                                                isC1 = true;
                                                image1 = '$image';
                                                send = '$path/$fileName';
                                                sendButton = true;
                                              });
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
                                      sendButton ? Icons.send : Icons.send,
                                      color: Colors.white,
                                    ),
                                    onPressed: () {
                                      if (sendButton) {
                                        if (!isC1) {
                                          sendMessage(false, _controller.text);
                                          _controller.clear();
                                          if (_scrollController.hasClients) {
                                            _scrollController.animateTo(
                                                _scrollController
                                                    .position.maxScrollExtent,
                                                duration:
                                                    Duration(milliseconds: 300),
                                                curve: Curves.easeOut);
                                          }
                                          setState(() {
                                            sendButton = false;
                                          });
                                        } else {
                                          sendMessage(true, send);
                                          isC1 = false;
                                          if (_scrollController.hasClients) {
                                            _scrollController.animateTo(
                                                _scrollController
                                                    .position.maxScrollExtent,
                                                duration:
                                                    Duration(milliseconds: 300),
                                                curve: Curves.easeOut);
                                          }
                                          setState(() {
                                            sendButton = false;
                                          });
                                        }
                                      }
                                    },
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 10)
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
          );
  }

  void suggestionsTextFunction(int index) {
    String text = chatSuggestionsList[index];
    if (text.length > 0) {
      _controller.text = _controller.value.text + text;
      setState(() {
        chatSuggestionsList.removeAt(index);
        sendButton = true;
      });
    } else {
      setState(() {
        sendButton = false;
      });
    }
  }

  // Widget bottomSheet() {
  //   return Container(
  //     height: 278,
  //     width: MediaQuery.of(context).size.width,
  //     child: Card(
  //       margin: const EdgeInsets.all(18.0),
  //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
  //       child: Padding(
  //         padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
  //         child: Column(
  //           children: [
  //             Row(
  //               mainAxisAlignment: MainAxisAlignment.center,
  //               children: [
  //                 iconCreation(
  //                     Icons.insert_drive_file, Colors.indigo, "Document"),
  //                 SizedBox(
  //                   width: 40,
  //                 ),
  //                 iconCreation(Icons.camera_alt, Colors.pink, "Camera"),
  //                 SizedBox(
  //                   width: 40,
  //                 ),
  //                 iconCreation(Icons.insert_photo, Colors.purple, "Gallery"),
  //               ],
  //             ),
  //             SizedBox(
  //               height: 30,
  //             ),
  //             Row(
  //               mainAxisAlignment: MainAxisAlignment.center,
  //               children: [
  //                 iconCreation(Icons.headset, Colors.orange, "Audio"),
  //                 SizedBox(
  //                   width: 40,
  //                 ),
  //                 iconCreation(Icons.location_pin, Colors.teal, "Location"),
  //                 SizedBox(
  //                   width: 40,
  //                 ),
  //                 iconCreation(Icons.person, Colors.blue, "Contact"),
  //               ],
  //             ),
  //           ],
  //         ),
  //       ),
  //     ),
  //   );
  // }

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

class SuggestionsBox extends StatefulWidget {
  SuggestionsBox({Key? key, required this.text, required this.controller})
      : super(key: key);
  String text;
  TextEditingController controller;

  @override
  State<SuggestionsBox> createState() => _SuggestionsBoxState();
}

class _SuggestionsBoxState extends State<SuggestionsBox> {
  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
