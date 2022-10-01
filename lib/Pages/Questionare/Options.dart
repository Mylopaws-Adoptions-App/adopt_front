import 'package:flutter/material.dart';

class Options extends StatefulWidget {
  // String question;
  // List options;
  // PageController controller;
  // MCQ({required this.question,required this.options,required this.controller});
  @override
  State<Options> createState() => _OptionsState();
}
// enum Role {option1,option2,option3,option4}

class _OptionsState extends State<Options> {

  // Role? _title = Role.option1;
  // List<bool> is_op = [false,true,false,false];
  // bool is_op1 = true;
  // bool is_op2 = false;
  // bool is_op3 = false;
  // bool is_op4 = false;
  List<String> one = ['option1', 'option2', 'option3','option4','option5','option6','option7','option8','option9','option10'];
  var _oneValue = 'option1';
  List<bool> is_click = [];
  List<bool> setList(){
    List<bool>temp = [];
    for(int i=0;i<one.length;i++){
      if(i==0){
        temp.add(true);
      }
      else{
        temp.add(false);
      }
    }
    return temp;
  }
  void setFalse(temp){
    for(int i=0;i<one.length;i++){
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

    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left:20,top: 105),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                IconButton(
                  onPressed: () {
                    // widget.controller.previousPage(
                    //   duration: Duration(milliseconds: 500),
                    //   curve: Curves.easeIn,
                    // );
                  },
                  icon: Icon(Icons.arrow_back)),
              ],
            ),
          ),
          SizedBox(
            height: 30,
          ),
          Padding(
            padding: const EdgeInsets.only(left:45.0),
            child: Text('Where is Dog ?',style: TextStyle(
                      color: Color(0xff333333),
                      fontSize: 40,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w600
                  ),),
          ),
          Expanded(
            child: ListView.separated(
                    itemCount: one.length,
                    // controller: ScrollController(),
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) => Padding(
                      padding: const EdgeInsets.only(left:45.0,right: 45.0),
                      child: Container(
                        height: 59,
                        child: ListTile(
                          tileColor: is_click[index] ? Color(0xff691A47):Colors.white,
                          title: Text('${one[index]}',
                          style: TextStyle(
                          color: is_click[index] ? Colors.white:Color(0xff333333),
                          fontSize: 16,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400
                      ),
                          ),
                          shape: RoundedRectangleBorder(
                          side: const BorderSide(width: 2,color: Color(0xff691A47)),
                          borderRadius: BorderRadius.circular(8)
                          ),
                          leading: Radio(
                            activeColor: Colors.white,
                            value: one[index],
                          groupValue: _oneValue,
                          onChanged: (value) {
                            setState(() {
                              _oneValue = value.toString();
                              setFalse(is_click);
                              is_click[index] = true;
                            });
                          },
                          ),
                          
                        ),
                      ),
                    ),
                  ),
           ),
          // SingleChildScrollView(
          //   child: Container(
          //     height: 100,
          //    child: ListView.builder(
          //         // physics: const NeverScrollableScrollPhysics(),
          //         itemCount: widget.options.length,
          //         itemBuilder: (context, index) {
          //           return Padding(
          //             padding: const EdgeInsets.only(left:45.0,right:45,bottom: 20),
          //             child: ListTile(
          //               tileColor: is_op[index] ? Color(0xff691A47):Colors.white,
          //                 textColor: is_op[index] ? Colors.white:Color(0xff333333),
          //                 shape: RoundedRectangleBorder(
          //                     side: BorderSide(width: 2,color: Color(0xff691A47)),
          //                     borderRadius: BorderRadius.circular(8)
          //                 ),
          //                 title: Text('${widget.options[index]}',style: TextStyle(
          //                     fontSize: 16,
          //                     fontFamily: 'Inter',
          //                     fontWeight: FontWeight.w400
          //                 ),),
          //                 leading: Radio(
          //                   activeColor: Colors.white,
          //                   value: Role.option1,
          //                   groupValue: _title,
          //                   onChanged: (Role? value) {
          //                     setState(() {
          //                       _title = value;
          //                       // is_op = [false,false,false,false];
          //                       // is_op[index] = true;
          //                     });
          //                   },
          //                 ),
          //             ),
          //           );
          //         },
          //       ),
          //   ),
          // )
        ],
      ),
    );
  }
}
