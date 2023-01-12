import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class Page2 extends StatefulWidget {
  @override
  State<Page2> createState() => _Page2State();
}

class _Page2State extends State<Page2> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xff691A47),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(
                top: MediaQuery.of(context).size.height * 0.10, bottom: 20),
            child: Container(
                width: MediaQuery.of(context).size.width * 0.8,
                child: Image.asset('images/splash.png')),
          ),
          Text(
            'MARKETPLACE',
            style: TextStyle(
              fontFamily: 'inter',
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
                top: MediaQuery.of(context).size.height * 0.17,
                bottom: 30,
                left: 52,
                right: 52),
            child: Container(
              color: Color(0xff691A47),
              child: Center(
                child: Text(
                  "Looking for a one-stop shop for all your pet care needs?",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).size.height * 0.08),
            child: Container(
              color: Color(0xff691A47),
              child: Center(
                child: Text(
                  "Check out our marketplace here",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'inter',
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: InkWell(
              onTap: () async {
                var whatsappUrl = "whatsapp://send?phone=+919036608453" +
                    "&text=${Uri.encodeComponent('Hi, I would like to enquire about Mylopaws Marketplace')}";
                try {
                  launch(whatsappUrl);
                } catch (e) {
                  //To handle error and display error message
                  print(e);
                  print('error');
                }
              },
              child: Padding(
                padding: const EdgeInsets.only(top: 8.0, bottom: 10),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    color: Colors.white,
                    width: MediaQuery.of(context).size.width * 0.75,
                    height: 58,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                            height: 20,
                            width: 20,
                            child: Image.asset('images/whatsapp.png')),
                        Padding(
                          padding: const EdgeInsets.only(left: 8.0),
                          child: Text(
                            'OPEN WHATSAPP',
                            style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: Color(0xff691A47)),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
