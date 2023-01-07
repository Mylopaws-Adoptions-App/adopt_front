import 'package:flutter/material.dart';

class Binary extends StatefulWidget {
  String question;
  PageController controller;

  //  List data = [];
  int id;
  var data;

  Binary(
      {required this.id,
      required this.question,
      required this.controller,
      required this.data});

  @override
  State<Binary> createState() => _BinaryState();
}

enum Role { yes, no }

class _BinaryState extends State<Binary> {
  Role? _title = Role.yes;
  bool is_yes = true;
  bool is_no = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
            ),
            Positioned(
              top: MediaQuery.of(context).size.height * (105 / 844),
              left: (20 / 390) * MediaQuery.of(context).size.width,
              child: IconButton(
                  onPressed: () {
                    widget.controller.previousPage(
                      duration: Duration(milliseconds: 500),
                      curve: Curves.easeIn,
                    );
                  },
                  icon: Icon(Icons.arrow_back)),
            ),
            Positioned(
              top: MediaQuery.of(context).size.height * (165 / 844),
              left: (45 / 390) * MediaQuery.of(context).size.width,
              right: (45 / 390) * MediaQuery.of(context).size.width,
              child: Container(
                height: MediaQuery.of(context).size.height * (670 / 844),
                width: MediaQuery.of(context).size.width,
                child: ListView(
                  physics: BouncingScrollPhysics(),
                  children: [
                    SizedBox(
                      width: (320 / 390) * MediaQuery.of(context).size.width,
                      child: Text(
                        '${widget.question}',
                        style: TextStyle(
                            color: Color(0xff333333),
                            fontSize:
                                (35 / 390) * MediaQuery.of(context).size.width,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                    Text(
                      '*compulsory',
                      style: TextStyle(
                          color: Color(0xffB3B3B3),
                          fontSize: 12,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400),
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                          top: MediaQuery.of(context).size.height * (75 / 844)),
                      child: Column(
                        children: <Widget>[
                          ListTile(
                            onTap: () {
                              setState(() {
                                _title = Role.yes;
                                is_yes = true;
                                is_no = false;
                              });
                            },
                            tileColor:
                                is_yes ? Color(0xff691A47) : Colors.white,
                            textColor:
                                is_yes ? Colors.white : Color(0xff333333),
                            shape: RoundedRectangleBorder(
                                side: BorderSide(
                                    width: 2, color: Color(0xff691A47)),
                                borderRadius: BorderRadius.circular(8)),
                            title: const Text(
                              'Yes',
                              style: TextStyle(
                                  fontSize: 16,
                                  fontFamily: 'Inter',
                                  fontWeight: FontWeight.w400),
                            ),
                            leading: Radio(
                              activeColor: Colors.white,
                              value: Role.yes,
                              groupValue: _title,
                              onChanged: (Role? value) {},
                            ),
                          ),
                          SizedBox(
                              height: MediaQuery.of(context).size.height *
                                  (20 / 844)),
                          ListTile(
                            onTap: () {
                              setState(() {
                                _title = Role.no;
                                is_yes = false;
                                is_no = true;
                              });
                            },
                            tileColor: is_no ? Color(0xff691A47) : Colors.white,
                            textColor: is_no ? Colors.white : Color(0xff333333),
                            shape: RoundedRectangleBorder(
                                side: BorderSide(
                                    width: 2, color: Color(0xff691A47)),
                                borderRadius: BorderRadius.circular(8)),
                            title: const Text(
                              'No',
                              style: TextStyle(
                                  fontSize: 16,
                                  fontFamily: 'Inter',
                                  fontWeight: FontWeight.w400),
                            ),
                            leading: Radio(
                              activeColor: Colors.white,
                              value: Role.no,
                              groupValue: _title,
                              onChanged: (Role? value) {},
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                          top: MediaQuery.of(context).size.height * (129 / 844),
                          left: (20 / 390) * MediaQuery.of(context).size.width,
                          right:
                              (20 / 390) * MediaQuery.of(context).size.width),
                      child: SizedBox(
                        height: MediaQuery.of(context).size.height * (50 / 844),
                        width: MediaQuery.of(context).size.width * (260 / 390),
                        child: ElevatedButton(
                          onPressed: () {
                            // widget.data['${widget.id}'] = is_yes?'Yes':'No';
                            widget.data['"${widget.id}"'] = {
                              '"answer"': is_yes ? '"Yes"' : '"No"'
                            };
                            print(widget.data);
                            widget.controller.nextPage(
                              duration: Duration(milliseconds: 500),
                              curve: Curves.easeIn,
                            );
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
                              shape: MaterialStateProperty.all<
                                      RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(6.0)))),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: MediaQuery.of(context).size.height * (116 / 844),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
