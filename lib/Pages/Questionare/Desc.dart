import 'package:flutter/material.dart';

class Descriptive extends StatefulWidget {
  String question;
  PageController controller;

  //  List data = [];
  var data;
  int id;

  Descriptive(
      {required this.id,
      required this.question,
      required this.controller,
      required this.data});

  @override
  State<Descriptive> createState() => _DescriptiveState();
}

class _DescriptiveState extends State<Descriptive> {
  TextEditingController descController = TextEditingController();
  bool isbutton = false;

  @override
  void initState() {
    super.initState();
    if (widget.data["${widget.id}"] == null) {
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
                      SizedBox(
                          height:
                              MediaQuery.of(context).size.height * (60 / 844)),
                      Container(
                        width: (300 / 390) * MediaQuery.of(context).size.width,
                        height:
                            (250 / 844) * MediaQuery.of(context).size.height,
                        child: TextField(
                            onChanged: (value) {
                              widget.data['"${widget.id}"'] = {
                                '"answer"': '"${descController.text}"'
                              };
                              setState(() {
                                if (value != '') {
                                  isbutton = true;
                                }
                                print(isbutton);
                              });
                            },
                            maxLength: 100,
                            style: TextStyle(color: Color(0xff000000)),
                            controller: descController,
                            keyboardType: TextInputType.text,
                            maxLines: 12,
                            decoration: InputDecoration(
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                    color: Color(0xffCCCCCC),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                    color: Color(0xff691A47),
                                  ),
                                ),
                                hintText: widget.data['"${widget.id}"'] != null
                                    ? widget.data['"${widget.id}"']['"answer"']
                                    : 'Anything you would like to write ...',
                                hintStyle: TextStyle(
                                    color: Color(0xff999999), fontSize: 12))),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                            top: MediaQuery.of(context).size.height *
                                (130 / 844),
                            left:
                                (20 / 390) * MediaQuery.of(context).size.width),
                        child: SizedBox(
                          height:
                              MediaQuery.of(context).size.height * (50 / 844),
                          width:
                              MediaQuery.of(context).size.width * (260 / 390),
                          child: ElevatedButton(
                            onPressed: () {
                              FocusManager.instance.primaryFocus?.unfocus();
                              // widget.data['${widget.id}'] = descController.text;
                              if ((widget.data['"${widget.id}"'] == null ||
                                      !isbutton) ==
                                  false) {
                                if (descController.text != '') {
                                  widget.data['"${widget.id}"'] = {
                                    '"answer"': '"${descController.text}"'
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
                                    (widget.data['"${widget.id}"'] == null ||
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
                              MediaQuery.of(context).size.height * (100 / 844))
                    ],
                  ),
                ),
              ),

              // Positioned(
              //   top: MediaQuery.of(context).size.height * (590 / 844),
              //   left: (286 / 390) * MediaQuery.of(context).size.width,
              //   child: Text(
              //     '20 words',
              //     style: TextStyle(
              //         color: Color(0xff999999),
              //         fontSize: 12,
              //         fontFamily: 'Inter',
              //         fontWeight: FontWeight.w400),
              //   ),
              // ),
            ],
          ),
        ],
      ),
    );
  }
}
