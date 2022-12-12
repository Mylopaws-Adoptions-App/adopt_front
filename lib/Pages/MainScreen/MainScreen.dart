import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mylos_adoption_app/Pages/Questionare/PageView.dart';
// import 'package:iconly/iconly.dart';
import 'package:mylos_adoption_app/Pages/Screens/Page_1.dart';
import 'package:mylos_adoption_app/Pages/Screens/Page_1_user.dart';
import 'package:mylos_adoption_app/Pages/Screens/Page_2.dart';
import 'package:mylos_adoption_app/Pages/Screens/Page_3.dart';
import 'package:mylos_adoption_app/Pages/Screens/Page_4.dart';
import 'package:mylos_adoption_app/Pages/Screens/Page_4_Adopter.dart';
import 'dart:convert';
// import 'dart:ffi';

class TestScreen extends StatefulWidget {
  final bool type;
  TestScreen({required this.type});
  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
  int pageIndex = 0;
  late List<StatefulWidget> pages;

  @override
  void initState() {
    super.initState();
    pages = [
      widget.type ? Page1Owner() : Page1(),
      //rescuer if true
      Page2(),
      // QuestionPages(type: true),
      Chatscreen(widget.type),
      widget.type ? Page4Adopter() : Page4(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[pageIndex],
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 10.0),
        child: Container(
          height: 60,
          decoration: BoxDecoration(
            color: Colors.white,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                enableFeedback: false,
                onPressed: () {
                  setState(() {
                    pageIndex = 0;
                  });
                },
                icon: pageIndex == 0
                    ? const Icon(
                        // IconlyBold.home,
                        Icons.home_rounded,
                        color: Color(0xff691A47),
                        size: 35,
                      )
                    : const Icon(
                        // IconlyLight.home,
                        Icons.home_outlined,
                        color: Color(0xff999999),
                        size: 35,
                      ),
              ),
              IconButton(
                enableFeedback: false,
                onPressed: () {
                  setState(() {
                    pageIndex = 1;
                  });
                },
                icon: pageIndex == 1
                    ? const Icon(
                        Icons.shopping_bag,
                        color: Color(0xff691A47),
                        size: 35,
                      )
                    : const Icon(
                        Icons.shopping_bag_outlined,
                        color: Color(0xff999999),
                        size: 35,
                      ),
              ),
              IconButton(
                enableFeedback: false,
                onPressed: () {
                  setState(() {
                    pageIndex = 2;
                  });
                },
                icon: pageIndex == 2
                    ? const Icon(
                        CupertinoIcons.chat_bubble_fill,
                        // Icons.widgets_rounded,
                        color: Color(0xff691A47),
                        size: 35,
                      )
                    : const Icon(
                        CupertinoIcons.chat_bubble,
                        color: Color(0xff999999),
                        size: 35,
                      ),
              ),
              IconButton(
                enableFeedback: false,
                onPressed: () {
                  setState(() {
                    pageIndex = 3;
                  });
                },
                icon: pageIndex == 3
                    ? const Icon(
                        Icons.person,
                        color: Color(0xff691A47),
                        size: 35,
                      )
                    : const Icon(
                        Icons.person_outline,
                        color: Color(0xff999999),
                        size: 35,
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
