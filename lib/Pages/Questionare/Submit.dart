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
    return Stack(
      children: [
        Positioned(
          top: MediaQuery.of(context).size.height * (229.5 / 844),
          left: (-35 / 390) * MediaQuery.of(context).size.width,
          child: Image(
            image: AssetImage("images/submitPage.png"),
            width: (459.5 / 390) * MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height * (535 / 844),
          ),
        ),
        Positioned(
          top: MediaQuery.of(context).size.height * (678 / 844),
          left: (65 / 390) * MediaQuery.of(context).size.width,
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
        ),
        Positioned(
          top: MediaQuery.of(context).size.height * (145 / 844),
          left: (45 / 390) * MediaQuery.of(context).size.width,
          child: SizedBox(
            width: (320 / 390) * MediaQuery.of(context).size.width,
            child: Text(
              "Hurray !",
              style: TextStyle(
                  color: Color(0xff333333),
                  fontSize: (40 / 390) * MediaQuery.of(context).size.width,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w600),
            ),
          ),
        ),
        Positioned(
          top: MediaQuery.of(context).size.height * (245 / 844),
          left: (65 / 390) * MediaQuery.of(context).size.width,
          child: SizedBox(
              width: (320 / 390) * MediaQuery.of(context).size.width,
              child: Row(
                children: [
                  SizedBox(
                      width: 20, child: Image.asset('images/greenCheck.png')),
                  Padding(
                    padding: const EdgeInsets.only(left: 20.0),
                    child: Text(
                      'Completed basic info',
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
                    ),
                  )
                ],
              )),
        ),
        Positioned(
          top: MediaQuery.of(context).size.height * (285 / 844),
          left: (65 / 390) * MediaQuery.of(context).size.width,
          child: SizedBox(
              width: (320 / 390) * MediaQuery.of(context).size.width,
              child: Row(
                children: [
                  SizedBox(
                      width: 20, child: Image.asset('images/greenCheck.png')),
                  Padding(
                    padding: const EdgeInsets.only(left: 20.0),
                    child: Text(
                      'Uploaded images',
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
                    ),
                  )
                ],
              )),
        ),
        Positioned(
          top: MediaQuery.of(context).size.height * (325 / 844),
          left: (65 / 390) * MediaQuery.of(context).size.width,
          child: SizedBox(
              width: (320 / 390) * MediaQuery.of(context).size.width,
              child: Row(
                children: [
                  SizedBox(
                      width: 20, child: Image.asset('images/greenCheck.png')),
                  Padding(
                    padding: const EdgeInsets.only(left: 20.0),
                    child: Text(
                      'Answered questions',
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
                    ),
                  )
                ],
              )),
        ),
      ],
    );
  }
}
