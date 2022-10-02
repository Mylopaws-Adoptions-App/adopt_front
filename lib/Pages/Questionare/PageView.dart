import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:mylos_adoption_app/Pages/Questionare/Binary.dart';
import 'package:mylos_adoption_app/Pages/Questionare/Desc.dart';
import 'dart:convert';

import 'package:mylos_adoption_app/Pages/Questionare/Input.dart';

import 'package:mylos_adoption_app/Pages/Questionare/Options.dart';

class QuestionPages extends StatefulWidget {
  @override
  State<QuestionPages> createState() => _QuestionPagesState();
}

class _QuestionPagesState extends State<QuestionPages> {
  PageController _controller = PageController();
  List<Widget> pages = [];

  void getPages() async {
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
            pages.add(Binary(question: jsonResponse["${i + 1}"]['question'], controller: _controller));
          }
          if(jsonResponse["${i + 1}"]['type'] == 'text'){
            pages.add(Descriptive(question: jsonResponse["${i + 1}"]['question'], controller: _controller));
          }
          if(jsonResponse["${i + 1}"]['type'] == 'MCQ'){
            pages.add(Options(question: jsonResponse["${i + 1}"]['question'],options:jsonResponse["${i + 1}"]['options'],controller: _controller));
          }
        }
      }
    } else {
      print(response.reasonPhrase);
    }
  }

  @override
  void initState() {
    getPages();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PageView(
      physics: NeverScrollableScrollPhysics(),
      controller: _controller,
      children: pages,
    );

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
}
