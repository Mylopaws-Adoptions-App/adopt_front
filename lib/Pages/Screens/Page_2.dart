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
      color: Colors.white,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(
                top: MediaQuery.of(context).size.height * 0.25,
                bottom: 30,
                left: 8,
                right: 8),
            child: Container(
              color: Colors.white,
              child: Center(
                child: Text(
                  "Looking for a one-stop shop for all your pet care needs?",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xff691A47),
                    fontSize: 35,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              color: Colors.white,
              child: Center(
                child: Text(
                  "Check out our Mylopaws Marketplace by clicking on the Whatsapp button below",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xff691A47),
                    fontSize: 35,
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
                    "&text=${Uri.encodeComponent('Hi, I would like to enquire about Mylopaw Marketplace')}";
                try {
                  launch(whatsappUrl);
                } catch (e) {
                  //To handle error and display error message
                  print(e);
                  print('error');
                }
              },
              child: Padding(
                padding: const EdgeInsets.only(top: 8.0, right: 15, bottom: 10),
                child: SizedBox(
                    width: 25, child: Image.asset('images/whatsapp.png')),
              ),
            ),
          )
        ],
      ),
    );
  }
}
