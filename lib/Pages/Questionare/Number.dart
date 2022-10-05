import 'package:flutter/material.dart';

class Number extends StatefulWidget {
  PageController controller;
  String question;
   List data = [];
  Number({ required this.question,required this.controller,required this.data});
  @override
  State<Number> createState() => _NumberState();
}


class _NumberState extends State<Number> {
    // TextEditingController nameController = TextEditingController();
    // TextEditingController ageController = TextEditingController();
    // TextEditingController emailController = TextEditingController();
     TextEditingController numberController = TextEditingController();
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
                top: MediaQuery.of(context).size.height * (165 / 844),
                left: (45 / 390) * MediaQuery.of(context).size.width,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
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

                  ],
                ),
              ),
               Positioned(
                  top:MediaQuery.of(context).size.height * (351/844),
                  left: (45/390) * MediaQuery.of(context).size.width ,
                  child: Container(
                    width: (300 / 390) * MediaQuery.of(context).size.width,
                    child: TextField(
                      style: TextStyle(color: Color(0xff000000)),
                      controller: numberController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(
                        color : Color(0xffCCCCCC),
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
                    hintText: 'Enter'
                    ),
                  ),
                  )
                ),
                // Positioned(
                //   top:MediaQuery.of(context).size.height * (430/844),
                //   left: (45/390) * MediaQuery.of(context).size.width ,
                //   child: Container(
                //     width: (300 / 390) * MediaQuery.of(context).size.width,
                //     child: TextField(
                //       style: TextStyle(color: Color(0xff000000)),
                //       controller: emailController,
                //     keyboardType: TextInputType.number,
                //     decoration: InputDecoration(
                //     enabledBorder: OutlineInputBorder(
                //       borderRadius: BorderRadius.circular(8),
                //       borderSide: BorderSide(
                //         color : Color(0xffCCCCCC),
                //         width: 2.0,
                //       ),
                //     ),
                //     focusedBorder: OutlineInputBorder(
                //       borderRadius: BorderRadius.circular(8),
                //       borderSide: BorderSide(
                //         color: Color(0xff691A47),
                //         width: 2.0,
                //       ),
                //     ),
                //     hintText: 'Age'
                //     ),
                //   ),
                //   )
                // ),
                // Positioned(
                //   top:MediaQuery.of(context).size.height * (509/844),
                //   left: (45/390) * MediaQuery.of(context).size.width ,
                //   child: Container(
                //     width: (300 / 390) * MediaQuery.of(context).size.width,
                //     child: TextField(
                //       style: TextStyle(color: Color(0xff000000)),
                //       controller: ageController,
                //     keyboardType: TextInputType.emailAddress,
                //     decoration: InputDecoration(
                //     enabledBorder: OutlineInputBorder(
                //       borderRadius: BorderRadius.circular(8),
                //       borderSide: BorderSide(
                //         color : Color(0xffCCCCCC),
                //         width: 2.0,
                //       ),
                //     ),
                //     focusedBorder: OutlineInputBorder(
                //       borderRadius: BorderRadius.circular(8),
                //       borderSide: BorderSide(
                //         color: Color(0xff691A47),
                //         width: 2.0,
                //       ),
                //     ),
                //     hintText: 'Email'
                //     ),
                //   ),
                //   )
                // ),
                
                Positioned(
                  top:MediaQuery.of(context).size.height * (678/844),
                  left: (65/390) * MediaQuery.of(context).size.width ,
                  child: SizedBox(
                    height: MediaQuery.of(context).size.height*(50/844),
                    width: MediaQuery.of(context).size.width*(260/390),
                    child: ElevatedButton(
                      onPressed: () {
                        FocusManager.instance.primaryFocus?.unfocus();
                        widget.data.add(numberController.text);
                        // widget.data.add(ageController.text);
                        // widget.data.add(nameController.text);
                        // widget.data.add(emailController.text);
                        print(widget.data);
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
                        //  backgroundColor:(!isActive)?
                        //   MaterialStateProperty.all<Color>(Color(0xffCCCCCC)):
                        //   MaterialStateProperty.all<Color>(Color(0xff691A47)),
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
