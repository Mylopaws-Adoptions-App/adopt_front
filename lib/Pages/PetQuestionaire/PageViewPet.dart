import 'dart:ffi';
import 'package:keyboard_dismisser/keyboard_dismisser.dart';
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

import '../../const.dart';

class PetQuestionPages extends StatefulWidget {
  @override
  State<PetQuestionPages> createState() => _PetQuestionPagesState();
}

class _PetQuestionPagesState extends State<PetQuestionPages> {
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
    var request = http.MultipartRequest(
        'GET', Uri.parse('${Constants.baseUrl}/api/question/?job=pet'));
    // http.StreamedResponse response = await request.send();

    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode >= 200 && response.statusCode < 300) {
      var jsonResponse = json.decode(response.body);
      if (jsonResponse != null) {
        print(jsonResponse.length);
        for (int i = 4; i < ((jsonResponse.length + 5)); i++) {
          // print(jsonResponse["${i + 1}"]['type']);
          if (i == 8) {
            print(i + 1);
            continue;
          }
          if (jsonResponse["${i + 1}"]['type'] == 'Boolean') {
            print(i + 1);
            pages.add(Binary(
              id: i + 1,
              question: jsonResponse["${i + 1}"]['question'],
              controller: _controller,
              data: data,
            ));
          }
          if (jsonResponse["${i + 1}"]['type'] == 'description') {
            print(i + 1);
            pages.add(Descriptive(
              id: i + 1,
              question: jsonResponse["${i + 1}"]['question'],
              controller: _controller,
              data: data,
            ));
          }
          if (jsonResponse["${i + 1}"]['type'] == 'MCQ') {
            print(i + 1);
            pages.add(Options(
              id: i + 1,
              question: jsonResponse["${i + 1}"]['question'],
              options: jsonResponse["${i + 1}"]['options'],
              controller: _controller,
              data: data,
            ));
          }
          if (jsonResponse["${i + 1}"]['type'] == 'input') {
            print(i + 1);
            pages.add(Input(
              id: i + 1,
              question: jsonResponse["${i + 1}"]['question'],
              controller: _controller,
              data: data,
              data2: data2,
              type: true,
            ));
          }
          if (jsonResponse["${i + 1}"]['type'] == 'number') {
            print(i + 1);
            pages.add(Number(
              id: i + 1,
              question: jsonResponse["${i + 1}"]['question'],
              controller: _controller,
              data: data,
              data2: data2,
              type: true,
            ));
          }
          if (jsonResponse["${i + 1}"]['type'] == 'images') {
            print(i + 1);
            pages.add(ImagePage(
              question: jsonResponse["${i + 1}"]['question'],
              id: i + 1,
              controller: _controller,
              data: imagesData,
              data2: imagesData2,
              type: true,
            ));
          }
          if (jsonResponse["${i + 1}"]['type'] == 'video') {
            print(i + 1);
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
    return KeyboardDismisser(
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
      ),
    );
  }

  void sendData() async {
    FlutterSecureStorage _secu = FlutterSecureStorage();
    var token = await _secu.read(key: 'token');
    print('token');
    print(token);
    var headers = {'Authorization': 'token $token'};
    String reqType = 'POST';
    String url = '${Constants.baseUrl}/api/pet/';
    var request = http.MultipartRequest(reqType, Uri.parse(url));
    request.fields.addAll({'data': '$data'});
    print('image data');
    print(imagesData.length);
    for (var i = 0; i < imagesData.length; i++) {
      print('image data');
      print(imagesData[i]);
      request.files
          .add(await http.MultipartFile.fromPath('photo', imagesData[i]));
    }

    request.headers.addAll(headers);
    print('hello2');
    http.StreamedResponse response = await request.send();
    print('req sent');
    if (response.statusCode >= 200 && response.statusCode < 300) {
      print(await response.stream.bytesToString());
      print('success');
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => TestScreen(
                  type: true,
                  pageIndex: 0,
                )),
      );
    } else {
      print('failed');
      print(response.reasonPhrase);
      print(response.request);
    }
  }
}
