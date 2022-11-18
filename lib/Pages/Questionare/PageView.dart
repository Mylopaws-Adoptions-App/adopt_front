import 'dart:ffi';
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

class QuestionPages extends StatefulWidget {
  bool type;
  QuestionPages({required this.type});
  @override
  State<QuestionPages> createState() => _QuestionPagesState();
}

class _QuestionPagesState extends State<QuestionPages> {
  PageController _controller = PageController();
  List<Widget> list = [];
  List mainData = [];
  List imagesData = [];
  List videoData = [];
  int step = 1;
  var data = new Map();
  late String job;

  Future<List<Widget>> getPages() async {
    List<Widget> pages = [];
    job = widget.type ? 'rescuer' : 'adopter';
    print(job);
    var request = http.MultipartRequest(
        'GET', Uri.parse('http://35.154.38.236:1337/api/question/?job=$job'));
    // http.StreamedResponse response = await request.send();

    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode >= 200 && response.statusCode < 300) {
      print("got it");
      print(response.body);
      var jsonResponse = json.decode(response.body);
      if (jsonResponse != null) {
        print(jsonResponse.length);
        for (int i = 0; i < jsonResponse.length; i++) {
          print(jsonResponse["${i + 1}"]['type']);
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
            ));
          }
          if (jsonResponse["${i + 1}"]['type'] == 'number') {
            pages.add(Number(
              id: i + 1,
              question: jsonResponse["${i + 1}"]['question'],
              controller: _controller,
              data: data,
            ));
          }
          if (jsonResponse["${i + 1}"]['type'] == 'images') {
            pages.add(ImagePage(
              controller: _controller,
              data: imagesData,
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
    return Scaffold(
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
                      padding: (5 / 390) * MediaQuery.of(context).size.width,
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
    );
  }

  void sendData() async {
    FlutterSecureStorage _secu = FlutterSecureStorage();
    // print(videoData[0]);
    print(job);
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
        url = 'http://35.154.38.236:1337/api/pet/';
      });
    } else {
      setState(() {
        reqType = 'PATCH';
        url = 'http://35.154.38.236:1337/api/profile/';
      });
    }
    print(reqType);
    print(url);
    print(data);
    var request = http.MultipartRequest(reqType, Uri.parse(url));
    // for (int i = 0; i < data.length; i++) {
    //   finaldata[i] = {data[i][Key]}
    // }
    request.fields.addAll({
      'data': '$data',
    });
    for (var i = 0; i < imagesData.length; i++) {
      request.files
          .add(await http.MultipartFile.fromPath('photo', imagesData[i]));
    }
    if (videoData.length > 0) {
      request.files
          .add(await http.MultipartFile.fromPath('video', videoData[0]));
    }

    request.headers.addAll(headers);
    // print(request.fields);
    // print(request.files[0]);
    print('hello2');
    http.StreamedResponse response = await request.send();
    print('req sent');
    if (response.statusCode >= 200 && response.statusCode < 300) {
      print(await response.stream.bytesToString());
      print('hello');
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => TestScreen(type: widget.type)),
      );
    } else {
      print('failed');
      print(response.reasonPhrase);
      print(response.request);
    }
  }
}
