import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:keyboard_dismisser/keyboard_dismisser.dart';
import 'package:mylos_adoption_app/Pages/Questionare/PageView.dart';
import 'package:mylos_adoption_app/Pages/Questionare/Submit.dart';
// import 'package:iconly/iconly.dart';
import 'package:mylos_adoption_app/Pages/Screens/Page_1.dart';
import 'package:mylos_adoption_app/Pages/Screens/Page_1_user.dart';
import 'package:mylos_adoption_app/Pages/Screens/Page_2.dart';
import 'package:mylos_adoption_app/Pages/Screens/Page_3.dart';
import 'package:mylos_adoption_app/Pages/Screens/Page_4.dart';
import 'package:mylos_adoption_app/Pages/Screens/Page_4_Adopter.dart';
import 'dart:convert';

import '../../marketplace/app/modules/MarketPlaceHome/views/market_place_home_view.dart';
// import 'dart:ffi';

class TestScreen extends StatefulWidget {
  final bool type;
  int pageIndex;
  TestScreen({required this.type, required this.pageIndex});
  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
  late List pages;

  @override
  void initState() {
    super.initState();
    pages = [
      widget.type ? Page1Owner() : Page1(),
      //rescuer if true
      MarketPlaceHomeView(),
      // QuestionPages(type: true),
      Chatscreen(widget.type),
      widget.type ? Page4Adopter() : Page4(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return KeyboardDismisser(
      child: Scaffold(
        body: pages[widget.pageIndex],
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
                      widget.pageIndex = 0;
                    });
                  },
                  icon: widget.pageIndex == 0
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
                      widget.pageIndex = 1;
                    });
                  },
                  icon: widget.pageIndex == 1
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
                      widget.pageIndex = 2;
                    });
                  },
                  icon: widget.pageIndex == 2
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
                      widget.pageIndex = 3;
                    });
                  },
                  icon: widget.pageIndex == 3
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
      ),
    );
  }
}
