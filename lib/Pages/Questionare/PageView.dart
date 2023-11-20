import 'dart:math';
import 'package:keyboard_dismisser/keyboard_dismisser.dart';
import 'package:mylos_adoption_app/Handlers/FirebaseHandler.dart';
import 'package:mylos_adoption_app/Pages/MainScreen/MainScreen.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:mylos_adoption_app/Pages/Questionare/Binary.dart';
import 'package:mylos_adoption_app/Pages/Questionare/Desc.dart';
import 'package:mylos_adoption_app/Pages/Questionare/Image.dart';
import 'dart:convert';

import 'package:mylos_adoption_app/Pages/Questionare/Input.dart';
import 'package:mylos_adoption_app/Pages/Questionare/Number.dart';
import 'package:mylos_adoption_app/Pages/Questionare/Options.dart';
import 'package:mylos_adoption_app/Pages/Questionare/Submit.dart';
import 'package:mylos_adoption_app/Pages/Questionare/Video.dart';
import '../../Handlers/RegisterHandler.dart';
import '../../const.dart';

class QuestionPages extends StatefulWidget {
  bool type;
  bool isExisting;
  String mobile;

  QuestionPages(
      {required this.type, required this.mobile, required this.isExisting});

  @override
  State<QuestionPages> createState() => _QuestionPagesState();
}

class _QuestionPagesState extends State<QuestionPages> {
  PageController _controller = PageController();
  List<Widget> list = [];
  List mainData = [];
  List imagesData = [];
  List imagesData2 = [];
  List videoData = [];
  int step = 1;
  var data = new Map();
  var data2 = new Map();
  late String job;

  Future<List<Widget>> getPages() async {
    List<Widget> pages = [];
    job = widget.type ? 'rescuer' : 'adopter';
    print(job);
    var request = http.MultipartRequest(
        'GET', Uri.parse('${Constants.baseUrl}/api/question/?job=$job'));
    // http.StreamedResponse response = await request.send();

    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode >= 200 && response.statusCode < 300) {
      // print("got it");
      print(response.body);
      var jsonResponse = json.decode(response.body);
      if (jsonResponse != null) {
        print(jsonResponse.length);
        for (int i = 0;
            i < (widget.isExisting ? 4 : (jsonResponse.length));
            i++) {
          // print(jsonResponse["${i + 1}"]['type']);
          if (jsonResponse["${i + 1}"]['type'] == 'Boolean') {
            pages.add(Binary(
              id: i + 1,
              question: jsonResponse["${i + 1}"]['question'],
              controller: _controller,
              data: data,
            ));
          }
          if (jsonResponse["${i + 1}"]['type'] == 'description') {
            pages.add(Descriptive(
              id: i + 1,
              question: jsonResponse["${i + 1}"]['question'],
              controller: _controller,
              data: data,
            ));
          }
          if (jsonResponse["${i + 1}"]['type'] == 'MCQ') {
            pages.add(Options(
              id: i + 1,
              question: jsonResponse["${i + 1}"]['question'],
              options: jsonResponse["${i + 1}"]['options'],
              controller: _controller,
              data: data,
            ));
          }
          if (jsonResponse["${i + 1}"]['type'] == 'input') {
            pages.add(Input(
              id: i + 1,
              question: jsonResponse["${i + 1}"]['question'],
              controller: _controller,
              data: data,
              data2: data2,
              type: widget.type,
            ));
          }
          if (jsonResponse["${i + 1}"]['type'] == 'number') {
            pages.add(Number(
              id: i + 1,
              question: jsonResponse["${i + 1}"]['question'],
              controller: _controller,
              data: data,
              data2: data2,
              type: widget.type,
            ));
          }
          if (jsonResponse["${i + 1}"]['type'] == 'images') {
            pages.add(ImagePage(
              question: jsonResponse["${i + 1}"]['question'],
              id: i + 1,
              controller: _controller,
              data: imagesData,
              data2: imagesData2,
              type: widget.isExisting ? true : widget.type,
            ));
          }
          if (jsonResponse["${i + 1}"]['type'] == 'video') {
            pages.add(VideoPage(
              controller: _controller,
              data: videoData,
            ));
          }
        }
        pages.add(Submit(submitData: sendData));
      }
      return pages;
    } else {
      print(response.reasonPhrase);
      return pages;
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        await _controller.previousPage(
            duration: Duration(milliseconds: 500), curve: Curves.easeIn);
        return false;
      },
      child: KeyboardDismisser(
        child: Scaffold(
          backgroundColor: Color(0xffffffff),
          body: FutureBuilder(
              future: getPages(),
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  list = snapshot.data as List<Widget>;
                  return Stack(
                    children: [
                      PageView(
                        physics: NeverScrollableScrollPhysics(),
                        controller: _controller,
                        children: list,
                        onPageChanged: (index) {
                          setState(() {
                            step = index + 1;
                          });
                        },
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: MediaQuery.of(context).size.height * (65 / 844),
                          left: (20 / 390) * MediaQuery.of(context).size.width,
                          right: (20 / 390) * MediaQuery.of(context).size.width,
                        ),
                        child: StepProgressIndicator(
                          totalSteps: list.length,
                          selectedColor: Color(0xff691A47),
                          currentStep: step,
                          roundedEdges: const Radius.circular(5),
                          padding:
                              (5 / 390) * MediaQuery.of(context).size.width,
                        ),
                      ),
                    ],
                  );
                } else {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: MediaQuery.of(context).size.width,
                        child: Center(
                          heightFactor: 1,
                          widthFactor: 1,
                          child: SizedBox(
                            height: 70,
                            width: 70,
                            child: CircularProgressIndicator(
                              color: Color(0xff691A47),
                              strokeWidth: 2.5,
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                }
              }),
        ),
      ),
    );
  }

  void sendData() async {
    await register(widget.mobile, widget.type, widget.isExisting, context);
    FlutterSecureStorage _secu = FlutterSecureStorage();
    // print(videoData[0]);
    // List finaldata = [];
    var token = await _secu.read(key: 'token');
    print('token');
    print(token);
    var headers = {'Authorization': 'token $token'};
    late String reqType;
    late String url;
    if (widget.type) {
      setState(() {
        reqType = 'POST';
        url = '${Constants.baseUrl}/api/pet/';
      });
    } else {
      setState(() {
        reqType = 'PATCH';
        url = '${Constants.baseUrl}/api/profile/';
      });
    }
    print(reqType);
    print(url);
    print(data);
    var request = http.MultipartRequest(reqType, Uri.parse(url));
    request.fields.addAll({'data': '$data'});
    print('image data');
    print(imagesData.length);
    for (var i = 0; i < min(imagesData.length, 4); i++) {
      print('image data');
      print(imagesData[i]);
      request.files
          .add(await http.MultipartFile.fromPath('photo', imagesData[i]));
    }

    cloudDebug('Json sent', '$data');

    request.headers.addAll(headers);
    print('hello2');
    http.StreamedResponse response = await request.send();
    print('req sent');
    print(response.statusCode);
    // var info = await response.stream.bytesToString();
    // print(info);
    if (response.statusCode >= 200 && response.statusCode < 300) {
      // print(await response.stream.bytesToString());
      var jsonResponse1 = await response.stream.bytesToString();
      print(jsonResponse1);
      cloudDebug('Success response', '$jsonResponse1');
      var jsonResponse = jsonDecode(jsonResponse1);
      print('success');
      await _secu.write(key: 'isExisting', value: widget.isExisting.toString());
      if (!widget.type) {
        await _secu.write(
            key: 'photo',
            value: jsonResponse['photo'].length == 0
                ? ""
                : jsonResponse['photo'][0]['path']);

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (context) => TestScreen(
                    type: widget.type,
                    pageIndex: 0,
                  )),
        );
      } else {
        sendrescuerData();
      }
    } else {
      print('failed');
      print(response.reasonPhrase);
      print(response.request);
      cloudDebug('error response', '${response.reasonPhrase}');
    }
  }

  void sendrescuerData() async {
    FlutterSecureStorage _secu = FlutterSecureStorage();
    var token = await _secu.read(key: 'token');
    print('token');
    print(token);
    var headers = {'Authorization': 'token $token'};
    String reqType = 'PATCH';
    String url = '${Constants.baseUrl}/api/profile/';
    print(reqType);
    print(url);
    print(data2);
    var request = http.MultipartRequest(reqType, Uri.parse(url));
    request.fields.addAll({'data': '$data2'});
    if (imagesData2.isNotEmpty) {
      int c = (imagesData2.length - 1);
      request.files
          .add(await http.MultipartFile.fromPath('photo', imagesData2[c]));
    }

    request.headers.addAll(headers);
    print('hello2');
    http.StreamedResponse response = await request.send();
    print('req sent');
    if (response.statusCode >= 200 && response.statusCode < 300) {
      // print(await response.stream.bytesToString());
      var jsonResponse1 = await response.stream.bytesToString();
      print(jsonResponse1);
      cloudDebug('rescuer data', '$jsonResponse1');
      var jsonResponse = jsonDecode(jsonResponse1);
      print('success of 2');
      await _secu.write(key: 'photo', value: jsonResponse['photo'][0]['path']);
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
            builder: (context) => TestScreen(
                  type: widget.type,
                  pageIndex: 0,
                )),
      );
    } else {
      print('failed of 2');
      print(response.reasonPhrase);
      // print(response.request);
      cloudDebug('rescuer failed', '${response.reasonPhrase}');
    }
  }
}
