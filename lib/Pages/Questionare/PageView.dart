import 'dart:ffi';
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
  // Map jsonData = {
  //   'name': '',
  //     'age': '',
  //     'email':'',
  //     'pet_type': '',
  //     'description': '',
  //     'is_vacc': '',
  //     'is_dewormed': '',
  //     'extra_data': '{}'
  // };

  Future<List<Widget>> getPages() async {
    List<Widget> pages = [];
    var request = http.MultipartRequest(
        'GET', Uri.parse('http://43.205.5.221:1337/api/question/?job=rescuer'));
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
              question: jsonResponse["${i + 1}"]['question'],
              controller: _controller,
              data: mainData,
            ));
          }
          if (jsonResponse["${i + 1}"]['type'] == 'description') {
            pages.add(Descriptive(
              question: jsonResponse["${i + 1}"]['question'],
              controller: _controller,
              data: mainData,
            ));
          }
          if (jsonResponse["${i + 1}"]['type'] == 'MCQ') {
            pages.add(Options(
              question: jsonResponse["${i + 1}"]['question'],
              options: jsonResponse["${i + 1}"]['options'],
              controller: _controller,
              data: mainData,
            ));
          }
          if (jsonResponse["${i + 1}"]['type'] == 'input') {
            pages.add(Input(
              question: jsonResponse["${i + 1}"]['question'],
              controller: _controller,
              data: mainData,
            ));
          }
          if (jsonResponse["${i + 1}"]['type'] == 'number') {
            pages.add(Number(
              question: jsonResponse["${i + 1}"]['question'],
              controller: _controller,
              data: mainData,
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
                    onPageChanged: (index){
                      setState(() {
                        step = index+1;
                      });
                    },
                  ),
                  Padding(
                    padding: EdgeInsets.only(top:MediaQuery.of(context).size.height * (65/844),left: (20/390) * MediaQuery.of(context).size.width,right: (20/390) * MediaQuery.of(context).size.width,),
                    child: StepProgressIndicator(
                      totalSteps: list.length,selectedColor: Color(0xff691A47),currentStep: step,roundedEdges: const Radius.circular(5),
                      padding: (5/390) * MediaQuery.of(context).size.width,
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

    //  FutureBuilder(
    //   future: getPages(),
    //   builder:
    // PageView(
    //     physics: NeverScrollableScrollPhysics(),
    //     controller: _controller,
    //     children: pages,
    //   ),
    // );

    // PageView(
    //   physics:NeverScrollableScrollPhysics(),
    //               controller: _controller,
    //               // onPageChanged: (index) {
    //               //   if (index == 9) {
    //               //     setState(() => is_lastpage = true);
    //               //   }

    //               //   if (index != 9) {
    //               //     setState(() {
    //               //       is_lastpage = false;
    //               //     });
    //               //   }
    //               //   if (index == 1) {
    //               //     setState(() => is_otp = true);
    //               //   }
    //               //   if (index != 1) {
    //               //     setState(() {
    //               //       is_otp = false;
    //               //     });
    //               //   }
    //               //   if (index == 0) {
    //               //     setState(() {
    //               //       is_firstpage = true;
    //               //     });
    //               //   }
    //               //   if (index != 0) {
    //               //     setState(() {
    //               //       is_firstpage = false;
    //               //     });
    //               //   }
    //               //   setState(() {
    //               //     linepers = persconst * (index + 1);
    //               //   });
    //               // },
    //               children: [
    //                 RegPage1(),
    //                 RegPage2(),
    //                 RegPage5(),
    //                 RegPage7(),
    //                 RegPage6(),
    //                 RegPage3(),
    //                 RegPage4(),
    //                 RegPage8(),
    //                 RegPage9(),
    //                 RegPage10(),
    //               ],
    //             );
  }

  void sendData() async {
    FlutterSecureStorage _secu = FlutterSecureStorage();
    print(imagesData);
    var token = _secu.read(key: 'token');
    var headers = {'Authorization': 'token c67086694fef01500601602559f10148e7145f5e'};
    var request =
        http.MultipartRequest('POST', Uri.parse('http://43.205.5.221:1337/api/pet/'));
    request.fields.addAll({
      'name': '${mainData[2]}',
      'age': '${mainData[3]}',
      'pet_type': '${mainData[0]}',
      'breed': 'labra',
      'description': '${mainData[6]}',
      'is_vacc': '${mainData[4]}',
      'is_dewormed': '${mainData[5]}',
      'extra_data': '{}'
    });
    for (var i = 0; i < imagesData.length; i++) {
    request.files.add(await http.MultipartFile.fromPath('photos', imagesData[i]));
  }
    request.files.add(await http.MultipartFile.fromPath(
        'video', '${videoData[0]}'));
    request.headers.addAll(headers);
    print(request.fields);
    print(request.files[0]);
    http.StreamedResponse response = await request.send();
    if (response.statusCode >= 200 && response.statusCode<300) {
      print(await response.stream.bytesToString());
    } else {
      print(response.reasonPhrase);
      print(response);
    }
  }
}
