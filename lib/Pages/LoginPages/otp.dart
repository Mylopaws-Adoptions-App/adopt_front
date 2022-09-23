import 'package:flutter/material.dart';

class OtpPage extends StatefulWidget {

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  var mobileController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color(0xFFFFFFFF),
        body:
        Stack(
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height,
                width: MediaQuery.of(context).size.width,
              ),
              Positioned(
                top: MediaQuery.of(context).size.height * (75 / 844),
                left: (20 / 390) * MediaQuery.of(context).size.width,
                child: IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.arrow_back)),
              ),
              Positioned(
                top:MediaQuery.of(context).size.height * (229.5/844),
                left: (-35/390) * MediaQuery.of(context).size.width ,
                child: Image(
                  image: AssetImage("images/otp_background.png"),
                  width: (459.5/390) * MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height * (535/844),
                ),
              ),
            ]
        )
    );
  }
}
