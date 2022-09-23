import 'package:flutter/material.dart';
import 'package:mylos_adoption_app/Pages/LoginPages/otp.dart';

class LoginPage extends StatefulWidget {

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  var mobileController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color(0xFFFFFFFF),
        body:
        Stack(
            children: [
              SizedBox(
                height: MediaQuery
                    .of(context)
                    .size
                    .height,
                width: MediaQuery
                    .of(context)
                    .size
                    .width,
              ),
              Positioned(
                top: MediaQuery
                    .of(context)
                    .size
                    .height * (75 / 844),
                left: (20 / 390) * MediaQuery
                    .of(context)
                    .size
                    .width,
                child: IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.arrow_back)),
              ),
              Positioned(
                top: MediaQuery
                    .of(context)
                    .size
                    .height * (131 / 844),
                left: (30 / 390) * MediaQuery
                    .of(context)
                    .size
                    .width,
                child: Text('Start\nRescueing', style: TextStyle(
                    color: Color(0xcc000000),
                    fontSize: 64,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w700
                ),),
              ),
              Positioned(
                top:MediaQuery.of(context).size.height * (164/844),
                left: (283/390) * MediaQuery.of(context).size.width ,
                child: Image(
                  image: AssetImage("images/login_paw.png"),
                  width: (43.11/390) * MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height * (48.38/844),
                ),
              ),
              Positioned(
                top:MediaQuery.of(context).size.height * (365/844),
                left: (38/390) * MediaQuery.of(context).size.width ,
                child: Text('Enter mobile number',style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w400
                ),),
              ),
              Positioned(
                top:MediaQuery.of(context).size.height * (390/844),
                left: (38/390) * MediaQuery.of(context).size.width ,
                child:SizedBox(
                  width: (283/390) * MediaQuery.of(context).size.width,
                  child: TextField(
                      style: TextStyle(
                        color: Color(0x80000000)
                      ),
                      controller: mobileController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFF000000))),
                        hintText: '+91 XXXXX XXXXX',
                      )),
                ),
              ),
              Positioned(
                top:MediaQuery.of(context).size.height * (476/844),
                left: (65/390) * MediaQuery.of(context).size.width ,
                child: SizedBox(
                  height: MediaQuery.of(context).size.height*(50/844),
                  width: MediaQuery.of(context).size.width*(260/390),
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) {
                        return OtpPage();
                      }));
                    },
                    child: Text('Get OTP',style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w500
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
              Positioned(
                top:MediaQuery.of(context).size.height * (571/844),
                left: (51/390) * MediaQuery.of(context).size.width ,
                child: Image(
                  image: AssetImage("images/or.png"),
                  width: (288/390) * MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height * (19/844),
                ),
              ),
              Positioned(
                top:MediaQuery.of(context).size.height * (635/844),
                left: (65/390) * MediaQuery.of(context).size.width ,
                child: SizedBox(
                  height: MediaQuery.of(context).size.height*(50/844),
                  width: MediaQuery.of(context).size.width*(260/390),
                  child: ElevatedButton(
                    onPressed: () {
                    },
                    child: Image(
                    image: AssetImage("images/signupgoogle.png"),
                    width: (193.54/390) * MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height * (20/844),
                    ),
                    style: ButtonStyle(
                        backgroundColor: MaterialStateProperty.all<Color>(Color(0xffffffff)),
                        side: MaterialStateProperty.all<BorderSide>(
                          BorderSide(
                            color: Colors.black,
                            width: 1
                          )
                        ),
                        shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                            RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.0)
                            )
                        )
                    ),
                  ),
                ),
              ),
              Positioned(
                top: MediaQuery
                    .of(context)
                    .size
                    .height * (729 / 844),
                left: (124 / 390) * MediaQuery
                    .of(context)
                    .size
                    .width,
                child: Text('mylos', style: TextStyle(
                    color: Color(0xb3CCCCCC),
                    fontSize: 48,
                    fontFamily: 'Rubik',
                    fontWeight: FontWeight.w700
                ),),
              ),
            ]
        )
    );
  }
}
