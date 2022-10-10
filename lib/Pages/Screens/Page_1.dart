import 'package:flutter/material.dart';
import 'package:coolicons/coolicons.dart';
import 'package:icon_forest/don_icons.dart';

class Page1 extends StatelessWidget {
  const Page1({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height,
                  width: MediaQuery.of(context).size.width,
                ),
                Positioned(
                  top:MediaQuery.of(context).size.height * (76/844),
                  left: (20.89/390) * MediaQuery.of(context).size.width ,
                  child: IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.refresh_sharp)),
                ),
                Positioned(
                  top:MediaQuery.of(context).size.height * (76/844),
                  left: (65.81/390) * MediaQuery.of(context).size.width ,
                  child: IconButton(
                      onPressed: () {},
                      icon: Icon(DonIcons.filter_o)),
                ),
                Positioned(
                  top:MediaQuery.of(context).size.height * (76/844),
                  left: (336/390) * MediaQuery.of(context).size.width ,
                  child: IconButton(
                      onPressed: () {},
                      icon: Icon(Coolicons.hamburger)),
                ),
              ],
            ),
          ],
        ),
      );
  }
}