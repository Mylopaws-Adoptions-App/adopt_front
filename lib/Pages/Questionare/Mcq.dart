import 'package:flutter/material.dart';

class MCQ extends StatefulWidget {
  String question;
  List options;
  PageController controller;
  MCQ({required this.question,required this.options,required this.controller});
  @override
  State<MCQ> createState() => _MCQState();
}
enum Role {cat,dog}

class _MCQState extends State<MCQ> {

  Role? _title = Role.cat;
  bool is_cat = true;
  bool is_dog = false;
  @override
  Widget build(BuildContext context) {
    print(widget.options);
    return Scaffold(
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
                top:MediaQuery.of(context).size.height * (105/844),
                left: (20/390) * MediaQuery.of(context).size.width ,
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
                top:MediaQuery.of(context).size.height * (165/844),
                left: (45/390) * MediaQuery.of(context).size.width ,
                child: Text('${widget.question}',style: TextStyle(
                    color: Color(0xff333333),
                    fontSize: 40,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w600
                ),),
              ),
              Positioned(
                top:MediaQuery.of(context).size.height * (220/844),
                left: (45/390) * MediaQuery.of(context).size.width ,
                child: Text('*compulsory',style: TextStyle(
                    color: Color(0xffB3B3B3),
                    fontSize: 12,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w400
                ),),
              ),
              // ListView.builder(
              //   physics: const NeverScrollableScrollPhysics(),
              //   itemCount: widget.options.length,
              //   itemBuilder: (context, index) {
              //     return ListTile(
              //       tileColor: is_cat ? Color(0xff691A47):Colors.white,
              //         textColor: is_cat ? Colors.white:Color(0xff333333),
              //         shape: RoundedRectangleBorder(
              //             side: BorderSide(width: 2,color: Color(0xff691A47)),
              //             borderRadius: BorderRadius.circular(8)
              //         ),
              //         title: Text('${widget.options[index]}',style: TextStyle(
              //             fontSize: 16,
              //             fontFamily: 'Inter',
              //             fontWeight: FontWeight.w400
              //         ),),
              //         leading: Radio(
              //           activeColor: Colors.white,
              //           value: Role.cat,
              //           groupValue: _title,
              //           onChanged: (Role? value) {
              //             setState(() {
              //               _title = value;
              //               is_cat = true;
              //               is_dog = false;
              //             });
              //           },
              //         ),
              //     );
              //   },
              // ),
              Column(
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.only(top: 350,left: 45,right: 45,bottom: 20 ),
                    child: ListTile(
                      tileColor: is_cat ? Color(0xff691A47):Colors.white,
                      textColor: is_cat ? Colors.white:Color(0xff333333),
                      shape: RoundedRectangleBorder(
                          side: BorderSide(width: 2,color: Color(0xff691A47)),
                          borderRadius: BorderRadius.circular(8)
                      ),
                      title: const Text('A cat',style: TextStyle(
                          fontSize: 16,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400
                      ),),
                      leading: Radio(
                        activeColor: Colors.white,
                        value: Role.cat,
                        groupValue: _title,
                        onChanged: (Role? value) {
                          setState(() {
                            _title = value;
                            is_cat = true;
                            is_dog = false;
                          });
                        },
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 45,right: 45),
                    child: ListTile(
                      tileColor: is_dog ? Color(0xff691A47):Colors.white,
                      textColor: is_dog ? Colors.white:Color(0xff333333),
                      shape: RoundedRectangleBorder(
                          side: BorderSide(width: 2,color: Color(0xff691A47)),
                          borderRadius: BorderRadius.circular(8)
                      ),
                      title: const Text('A dog',style: TextStyle(
                          fontSize: 16,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400
                      ),),
                      leading: Radio(
                        activeColor: Colors.white,
                        value: Role.dog,
                        groupValue: _title,
                        onChanged: (Role? value) {
                          setState(() {
                            _title = value;
                            is_cat = false;
                            is_dog = true;
                          });
                        },
                      ),
                    ),
                  ),
                ],
              ),
              Positioned(
                top:MediaQuery.of(context).size.height * (678/844),
                left: (65/390) * MediaQuery.of(context).size.width ,
                child: SizedBox(
                  height: MediaQuery.of(context).size.height*(50/844),
                  width: MediaQuery.of(context).size.width*(260/390),
                  child: ElevatedButton(
                    onPressed: () {
                      widget.controller.nextPage(
                        duration: Duration(milliseconds: 500),
                        curve: Curves.easeIn,
                      );
                    },
                    child: Text('Next',style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w300
                    ),),
                    style: ButtonStyle(
                        backgroundColor: MaterialStateProperty.all<Color>(Color(0xff691A47)),
                        shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                            RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6.0)
                            )
                        )
                    ),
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
