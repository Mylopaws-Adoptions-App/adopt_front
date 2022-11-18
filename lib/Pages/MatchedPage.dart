import 'package:flutter/material.dart';

class MatchedPage extends StatefulWidget {
  final String Owner;
  // final String Pet;
  const MatchedPage({super.key, required this.Owner});

  @override
  State<MatchedPage> createState() => _MatchedPageState();
}

class _MatchedPageState extends State<MatchedPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff691A47),
      body: Container(
        padding: EdgeInsets.only(top: 30),
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              "images/wohoo.png",
              height: 100,
              width: 200,
            ),
            Text(
              "it's a match",
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
            Container(
              height: 100,
              // width: MediaQuery.of(context).size.width,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Positioned(
                    top: 5,
                    left: MediaQuery.of(context).size.width / 2.1,
                    child: CircleAvatar(
                      backgroundColor: Colors.transparent,
                      backgroundImage: Image.network(widget.Owner).image,
                      radius: 45,
                    ),
                  ),
                  Positioned(
                    top: 5,
                    left: MediaQuery.of(context).size.width / 3.5,
                    child: CircleAvatar(
                      backgroundColor: Colors.transparent,
                      backgroundImage:
                          AssetImage("images/unsplash_MTZTGvDsHFY.png"),
                      radius: 45,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              height: 170,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                      width: 200,
                      height: 60,
                      child: MaterialButton(
                        onPressed: () {},
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(50)),
                        child: Text("Go to chat",
                            style:
                                TextStyle(color: Colors.black, fontSize: 16)),
                      )),
                  SizedBox(
                    height: 20,
                  ),
                  SizedBox(
                    width: 200,
                    height: 60,
                    child: MaterialButton(
                      onPressed: () {
                        print('back pushed');
                        Navigator.pop(context);
                      },
                      color: Colors.white30,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50),
                          side: BorderSide(width: 2, color: Colors.white)),
                      child: Text("Back",
                          style: TextStyle(color: Colors.white, fontSize: 16)),
                    ),
                  ),
                ],
              ),
            ),
            Image.asset(
              "images/splash.png",
              width: 170,
              height: 40,
              color: Colors.white38,
            )
          ],
        ),
      ),
    );
  }
}
