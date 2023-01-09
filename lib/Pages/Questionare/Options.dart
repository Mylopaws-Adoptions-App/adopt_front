import 'package:flutter/material.dart';

class Options extends StatefulWidget {
  String question;
  List options;
  PageController controller;
  var data;
  int id;

  Options(
      {required this.id,
      required this.question,
      required this.options,
      required this.controller,
      required this.data});

  @override
  State<Options> createState() => _OptionsState();
}

class _OptionsState extends State<Options> {
  var _initialValue;
  List<bool> is_click = [];

  List<bool> setList() {
    List<bool> temp = [];
    _initialValue = widget.options[0];
    for (int i = 0; i < widget.options.length; i++) {
      if (i == 0) {
        temp.add(true);
      } else {
        temp.add(false);
      }
    }
    return temp;
  }

  void setFalse(temp) {
    for (int i = 0; i < widget.options.length; i++) {
      temp[i] = false;
    }
  }

  @override
  void initState() {
    is_click = setList();

    super.initState();
  }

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
                height: MediaQuery.of(context).size.height * (679 / 844),
                width: MediaQuery.of(context).size.width,
                child: ListView(
                  children: [
                    SizedBox(
                      width: (320 / 390) * MediaQuery.of(context).size.width,
                      child: Text(
                        '${widget.question}',
                        style: TextStyle(
                            color: Color(0xff333333),
                            fontSize: 40,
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
                        top: MediaQuery.of(context).size.height * (60 / 844),
                      ),
                      child: SizedBox(
                        height:
                            MediaQuery.of(context).size.height * (300 / 844),
                        child: ListView.separated(
                          physics: widget.options.length < 4
                              ? NeverScrollableScrollPhysics()
                              : BouncingScrollPhysics(),
                          itemCount: widget.options.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 20),
                          itemBuilder: (context, index) => GestureDetector(
                            onTap: () {
                              setState(() {
                                _initialValue =
                                    widget.options[index].toString();
                                setFalse(is_click);
                                is_click[index] = true;
                              });
                            },
                            child: Container(
                              height: 59,
                              decoration: BoxDecoration(
                                color: is_click[index]
                                    ? Color(0xff691A47)
                                    : Colors.white,
                                border: Border.all(
                                  width: 2,
                                  color: Color(0xff691A47),
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                children: [
                                  Radio(
                                    activeColor: Colors.white,
                                    value: widget.options[index].toString(),
                                    groupValue: _initialValue.toString(),
                                    onChanged: (value) {},
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 10.0),
                                    child: Text(
                                      '${widget.options[index]}',
                                      style: TextStyle(
                                          color: is_click[index]
                                              ? Colors.white
                                              : Color(0xff333333),
                                          fontSize: 16,
                                          fontFamily: 'Inter',
                                          fontWeight: FontWeight.w400),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                        top: MediaQuery.of(context).size.height * (84 / 844),
                        bottom:
                            MediaQuery.of(context).size.height * (116 / 844),
                        left: (20 / 390) * MediaQuery.of(context).size.width,
                        right: (20 / 390) * MediaQuery.of(context).size.width,
                      ),
                      child: SizedBox(
                        height: MediaQuery.of(context).size.height * (50 / 844),
                        width: MediaQuery.of(context).size.width * (260 / 390),
                        child: ElevatedButton(
                          onPressed: () {
                            widget.data['"${widget.id}"'] = {
                              '"answer"': '"$_initialValue"'
                            };
                            // widget.data.add(_initialValue);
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
