import 'package:flutter/material.dart';
import 'package:keyboard_dismisser/keyboard_dismisser.dart';
import 'package:mylos_adoption_app/Pages/LoginPages/Login.dart';
import 'package:shared_preferences/shared_preferences.dart';

class QuestionFirst extends StatefulWidget {
  final PageController pageController;

  const QuestionFirst({required this.pageController});

  @override
  State<QuestionFirst> createState() => _QuestionFirstState();
}

enum Role { rescurer, adopter }

class _QuestionFirstState extends State<QuestionFirst> {
  Role? _title = Role.rescurer;
  bool is_rescurer = true;
  bool is_adopter = false;
  bool type = true;
  @override
  Widget build(BuildContext context) {
    return KeyboardDismisser(
      child: Scaffold(
        backgroundColor: Color(0xFFFFFFFF),
        body: Column(
          children: [
            Stack(
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height,
                  width: MediaQuery.of(context).size.width,
                ),
                Positioned(
                  top: MediaQuery.of(context).size.height * (75 / 844),
                  left: (20 / 390) * MediaQuery.of(context).size.width,
                  child: IconButton(
                      onPressed: () {
                        widget.pageController.previousPage(
                          duration: Duration(milliseconds: 500),
                          curve: Curves.easeIn,
                        );
                      },
                      icon: Icon(Icons.arrow_back)),
                ),
                Positioned(
                  top: MediaQuery.of(context).size.height * (155 / 844),
                  left: (45 / 390) * MediaQuery.of(context).size.width,
                  child: Text(
                    'Are you ?',
                    style: TextStyle(
                        color: Color(0xff333333),
                        fontSize: 40,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w600),
                  ),
                ),
                Column(
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.only(
                          top: 350, left: 45, right: 45, bottom: 20),
                      child: ListTile(
                        onTap: () {
                          setState(() {
                            _title = Role.rescurer;
                            is_rescurer = true;
                            is_adopter = false;
                            type = true;
                          });
                        },
                        tileColor:
                            is_rescurer ? Color(0xff691A47) : Colors.white,
                        textColor:
                            is_rescurer ? Colors.white : Color(0xff333333),
                        shape: RoundedRectangleBorder(
                            side:
                                BorderSide(width: 2, color: Color(0xff691A47)),
                            borderRadius: BorderRadius.circular(8)),
                        title: const Text(
                          'A rescuer',
                          style: TextStyle(
                              fontSize: 16,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w400),
                        ),
                        leading: Radio(
                          activeColor: Colors.white,
                          value: Role.rescurer,
                          groupValue: _title,
                          onChanged: (Role? value) {},
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 45, right: 45),
                      child: ListTile(
                        onTap: () {
                          setState(() {
                            _title = Role.adopter;
                            is_rescurer = false;
                            is_adopter = true;
                            type = false;
                          });
                        },
                        tileColor:
                            is_adopter ? Color(0xff691A47) : Colors.white,
                        textColor:
                            is_adopter ? Colors.white : Color(0xff333333),
                        shape: RoundedRectangleBorder(
                            side:
                                BorderSide(width: 2, color: Color(0xff691A47)),
                            borderRadius: BorderRadius.circular(8)),
                        title: const Text(
                          'An adopter',
                          style: TextStyle(
                              fontSize: 16,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w400),
                        ),
                        leading: Radio(
                          activeColor: Colors.white,
                          value: Role.adopter,
                          groupValue: _title,
                          onChanged: (Role? value) {},
                        ),
                      ),
                    ),
                  ],
                ),
                Positioned(
                  top: MediaQuery.of(context).size.height * (701 / 844),
                  left: (65 / 390) * MediaQuery.of(context).size.width,
                  child: SizedBox(
                    height: MediaQuery.of(context).size.height * (50 / 844),
                    width: MediaQuery.of(context).size.width * (260 / 390),
                    child: ElevatedButton(
                      onPressed: () async {
                        SharedPreferences storage = await SharedPreferences.getInstance();
                        var token = await storage.getString('token');
                        await storage.setString(
                            'type', type.toString());
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) {
                          return LoginPage(type: type);
                        }));
                      },
                      child: Text(
                        'Next',
                        style: TextStyle(
                            fontSize: 16,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w300),
                      ),
                      style: ButtonStyle(
                          backgroundColor: MaterialStateProperty.all<Color>(
                              Color(0xff691A47)),
                          shape:
                              MaterialStateProperty.all<RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(6.0)))),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
