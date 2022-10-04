import 'package:flutter/material.dart';

class Submit extends StatefulWidget {
  Function submitData;
  Submit({required this.submitData});
  @override
  State<Submit> createState() => _SubmitState();
}



class _SubmitState extends State<Submit> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      body: Center(
        child: SizedBox(
                  height: MediaQuery.of(context).size.height * (50 / 844),
                  width: MediaQuery.of(context).size.width * (260 / 390),
                  child: ElevatedButton(
                    onPressed: () {
                      widget.submitData();
                    },
                    child: Text(
                      'Submit',
                      style: TextStyle(
                          fontSize: 16,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w300),
                    ),
                    style: ButtonStyle(
                        backgroundColor:
                            MaterialStateProperty.all<Color>(Color(0xff691A47)),
                        shape:
                            MaterialStateProperty.all<RoundedRectangleBorder>(
                                RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(6.0)))),
                  ),
                ),      )
    );
  }
}
