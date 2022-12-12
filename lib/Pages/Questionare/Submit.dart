import 'package:flutter/material.dart';

class Submit extends StatefulWidget {
  Function submitData;
  Submit({required this.submitData});
  @override
  State<Submit> createState() => _SubmitState();
}

class _SubmitState extends State<Submit> {
  bool circle = false;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        height: MediaQuery.of(context).size.height * (50 / 844),
        width: MediaQuery.of(context).size.width * (260 / 390),
        child: ElevatedButton(
          onPressed: () {
            setState(() {
              circle = true;
            });
            widget.submitData();
          },
          child: circle
              ? CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2.0,
                )
              : Text(
                  'Submit',
                  style: TextStyle(
                      fontSize: 16,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w300),
                ),
          style: ButtonStyle(
              backgroundColor:
                  MaterialStateProperty.all<Color>(Color(0xff691A47)),
              shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                  RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6.0)))),
        ),
      ),
    );
  }
}
