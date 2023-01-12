import 'package:flutter/material.dart';

class Input extends StatefulWidget {
  PageController controller;
  String question;

  //  List data = [];
  var data;
  var data2;
  int id;
  bool type;

  Input(
      {required this.id,
      required this.question,
      required this.controller,
      required this.data,
      required this.data2,
      required this.type});

  @override
  State<Input> createState() => _InputState();
}

class _InputState extends State<Input> {
  TextEditingController inputController = TextEditingController();
  bool isbutton = false;

  @override
  void initState() {
    super.initState();
    if (widget.data['"${widget.id}"'] == null) {
      setState(() {
        isbutton = false;
      });
    } else {
      setState(() {
        isbutton = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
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
                  height: MediaQuery.of(context).size.height * (680 / 844),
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
                              fontSize: (40 / 390) *
                                  MediaQuery.of(context).size.width,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w600),
                        ),
                      ),
                      Align(
                        alignment: Alignment.topLeft,
                        child: Text(
                          '*compulsory',
                          style: TextStyle(
                              color: Color(0xffB3B3B3),
                              fontSize: 12,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w400),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                            top: MediaQuery.of(context).size.height *
                                (113 / 844)),
                        child: Container(
                          width:
                              (300 / 390) * MediaQuery.of(context).size.width,
                          child: TextField(
                            maxLength: 50,
                            onChanged: (value) {
                              if (widget.type && widget.id < 5) {
                                widget.data2['"${widget.id}"'] = {
                                  '"answer"': '"${inputController.text}"'
                                };
                              } else {
                                widget.data['"${widget.id}"'] = {
                                  '"answer"': '"${inputController.text}"'
                                };
                              }
                              setState(() {
                                if (value != '') {
                                  isbutton = true;
                                }
                                print('is button');
                                print(isbutton);
                              });
                            },
                            style: TextStyle(color: Color(0xff000000)),
                            controller: inputController,
                            keyboardType: TextInputType.text,
                            decoration: InputDecoration(
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: BorderSide(
                                    color: Color(0xffCCCCCC),
                                    width: 2.0,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: BorderSide(
                                    color: Color(0xff691A47),
                                    width: 2.0,
                                  ),
                                ),
                                hintText: (widget.data['"${widget.id}"'] !=
                                        null)
                                    ? widget.data['"${widget.id}"']['"answer"']
                                    : 'Enter'),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                            top: MediaQuery.of(context).size.height *
                                (120 / 844),
                            left:
                                MediaQuery.of(context).size.width * (20 / 390),
                            right:
                                MediaQuery.of(context).size.width * (20 / 390)),
                        child: SizedBox(
                          height:
                              MediaQuery.of(context).size.height * (50 / 844),
                          width:
                              MediaQuery.of(context).size.width * (260 / 390),
                          child: ElevatedButton(
                            onPressed: () {
                              FocusManager.instance.primaryFocus?.unfocus();
                              // widget.data['${widget.id}'] = inputController.text;
                              if ((widget.data['"${widget.id}"'] == null ||
                                      !isbutton) ==
                                  false) {
                                if (inputController.text != '') {
                                  widget.data['"${widget.id}"'] = {
                                    '"answer"': '"${inputController.text}"'
                                  };
                                }
                                print(widget.data);
                                widget.controller.nextPage(
                                  duration: Duration(milliseconds: 500),
                                  curve: Curves.easeIn,
                                );
                              }
                              if ((widget.data2['"${widget.id}"'] == null ||
                                      !isbutton) ==
                                  false) {
                                if (inputController.text != '') {
                                  widget.data2['"${widget.id}"'] = {
                                    '"answer"': '"${inputController.text}"'
                                  };
                                }
                                print(widget.data);
                                widget.controller.nextPage(
                                  duration: Duration(milliseconds: 500),
                                  curve: Curves.easeIn,
                                );
                              }
                            },
                            child: Text(
                              'Next',
                              style: TextStyle(
                                  fontSize: 16,
                                  fontFamily: 'Inter',
                                  fontWeight: FontWeight.w300),
                            ),
                            style: ButtonStyle(
                                backgroundColor:
                                    ((widget.data2['"${widget.id}"'] == null &&
                                                widget.data['"${widget.id}"'] ==
                                                    null) ||
                                            !isbutton)
                                        ? MaterialStateProperty.all<Color>(
                                            Color(0xffCCCCCC))
                                        : MaterialStateProperty.all<Color>(
                                            Color(0xff691A47)),
                                // backgroundColor: MaterialStateProperty.all<Color>(Color(0xff691A47)),
                                shape: MaterialStateProperty.all<
                                        RoundedRectangleBorder>(
                                    RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(6.0)))),
                          ),
                        ),
                      ),
                      SizedBox(
                        height:
                            MediaQuery.of(context).size.height * (101 / 844),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
