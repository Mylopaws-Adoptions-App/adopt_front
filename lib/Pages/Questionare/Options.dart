import 'package:flutter/material.dart';

class Options extends StatefulWidget {
  String question;
  List options;
  PageController controller;
  Options({required this.question,required this.options,required this.controller});
  @override
  State<Options> createState() => _OptionsState();
}

class _OptionsState extends State<Options> {

  // List<String> one = ['option1', 'option2', 'option3','option4','option5','option6','option7','option8','option9','option10'];
  var _initialValue;
  List<bool> is_click = [];
  List<bool> setList(){
    List<bool>temp = [];
    _initialValue = widget.options[0];
    for(int i=0;i<widget.options.length;i++){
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
    for(int i=0;i<widget.options.length;i++){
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
            padding: EdgeInsets.only(left: (20/390) * MediaQuery.of(context).size.width ,top:MediaQuery.of(context).size.height*(105/844),),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                IconButton(
                  onPressed: () {
                    widget.controller.previousPage(
                      duration: Duration(milliseconds: 500),
                      curve: Curves.easeIn,
                    );
                  },
                  icon: Icon(Icons.arrow_back)),
              ],
            ),
          ),
          SizedBox(height: MediaQuery.of(context).size.height*(25/844),),
          Padding(
            padding: EdgeInsets.only(left:MediaQuery.of(context).size.width*(45/390),),
            child: Text('Where is Dog ?',style: TextStyle(
                      color: Color(0xff333333),
                      fontSize: 40,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w600
                  ),),
          ),
          Padding(
            padding: EdgeInsets.only(left:MediaQuery.of(context).size.width*(45/390),),
            child: Text('*compulsory',style: TextStyle(
                      color: Color(0xffB3B3B3),
                      fontSize: 12,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w400
                  ),),
          ),
         SizedBox(height: MediaQuery.of(context).size.height*(60/844),),
          SizedBox(
            height: MediaQuery.of(context).size.height*(300/844),
            child: ListView.separated(
                    physics: widget.options.length<4?NeverScrollableScrollPhysics():null,
                    itemCount: widget.options.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 20),
                    itemBuilder: (context, index) => Padding(
                      padding: const EdgeInsets.only(left:45.0,right: 45.0),
                      child: Container(
                        height: 59,
                        decoration: BoxDecoration(
                          color: is_click[index] ? Color(0xff691A47):Colors.white,
                          border: Border.all(width: 2, color: Color(0xff691A47),),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            Radio(
                              activeColor: Colors.white,
                              value: widget.options[index].toString(),
                              groupValue: _initialValue.toString(),
                              onChanged: (value) {
                                setState(() {
                                  _initialValue = value.toString();
                                  setFalse(is_click);
                                  is_click[index] = true;
                                });
                              },
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left:10.0),
                              child: Text('${widget.options[index]}',
                                style: TextStyle(
                                color: is_click[index] ? Colors.white:Color(0xff333333),
                                fontSize: 16,
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w400
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
            
           ),
          SizedBox(height: MediaQuery.of(context).size.height*(84/844),),
          Padding(
            padding: EdgeInsets.only(left:MediaQuery.of(context).size.width*(65/390),),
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
    );
  }
}
