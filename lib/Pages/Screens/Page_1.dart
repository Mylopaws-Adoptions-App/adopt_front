import 'package:appinio_swiper/appinio_swiper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:coolicons/coolicons.dart';
import 'package:icon_forest/don_icons.dart';
import 'package:mylos_adoption_app/Widgets/swipe_card.dart';

class Page1 extends StatefulWidget {
  @override
  State<Page1> createState() => _Page1State();
}

enum Role { yes, no }

class _Page1State extends State<Page1> {

  AppinioSwiperController swiperController = AppinioSwiperController();

  List<Widget> cards = [
    SwipeCard(),
    SwipeCard(),
    SwipeCard(),
  ];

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
                    onPressed: () {                      
                      setState(() {
                        swiperController.unswipe();
                      });
                    },
                    icon: Icon(Icons.refresh_sharp)),
              ),
              Positioned(
                top:MediaQuery.of(context).size.height * (76/844),
                left: (65.81/390) * MediaQuery.of(context).size.width ,
                child: IconButton(
                    onPressed: () {
                      showModalBottomSheet(
                        context: context,
                        builder: (context)=>SingleChildScrollView(
                          child: Container(
                            color: Color(0xFF757575),
                            padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
                            child: Container(
                              color: Color(0xFF757575),
                              child: Container(
                                padding: EdgeInsets.all(25.0),
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(40.0), topRight: Radius.circular(40.0),
                                    )
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.stretch,
                                  children: [
                                  Stack(
                                    children: [
                                      SizedBox(
                                        height: MediaQuery.of(context).size.height,
                                        width: MediaQuery.of(context).size.width,
                                      ),
                                      Positioned(
                                        top:MediaQuery.of(context).size.height * (92/844),
                                        left: (30/390) * MediaQuery.of(context).size.width ,
                                        child: Text('Want to change ?',style: TextStyle(
                                          fontSize: 24,
                                          fontWeight: FontWeight.w600,
                                        ),)
                                      ),
                                      Positioned(
                                        top:MediaQuery.of(context).size.height * (131/844),
                                        left: (30/390) * MediaQuery.of(context).size.width ,
                                        child: Text('you can change your selection any time',style: TextStyle(
                                          color: Color(0xff999999),
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                        ),)
                                      ),
                                      Positioned(
                                        top:MediaQuery.of(context).size.height * (40/844),
                                        left: (300/390) * MediaQuery.of(context).size.width ,
                                        child: IconButton(
                                            onPressed: () {
                                              Navigator.pop(context);
                                            },
                                            icon: Icon(Icons.close)),
                                      ),
                                    ]
                                  ),                 
                                  ],
                                ),
                              ),
                            )
                          ),
                        ),
                      );
                    },
                    icon: Icon(DonIcons.filter_o)),
              ),
              Positioned(
                top:MediaQuery.of(context).size.height * (76/844),
                left: (336/390) * MediaQuery.of(context).size.width ,
                child: IconButton(
                    onPressed: () {},
                    icon: Icon(Coolicons.hamburger)),
              ),
              Positioned(
                top:MediaQuery.of(context).size.height * (100/844),
                left: 18,
                child: SizedBox(
                  height: MediaQuery.of(context).size.height * 0.8,
                  width: MediaQuery.of(context).size.width - 32,
                  child: AppinioSwiper(
                    cards: cards,  
                    controller: swiperController,                  
                  ),
                ),
              ),
              Positioned(
                top:MediaQuery.of(context).size.height * (400/844),
                left: 18,
                child: SizedBox(
                  height: 100,
                  width: MediaQuery.of(context).size.width - 32,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            swiperController.swipeLeft();
                          });
                        },
                        child: Image.asset("images/left_swipe.png", height: 30, width: 30, color: Colors.grey[600],)
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            swiperController.swipeRight();
                          });
                        },
                        child: Image.asset("images/right_swipe.png", height: 30, width: 30, color: Colors.grey[600],)
                      ),
                    ],
                  )
                ),
              ),
            ],
          ),
        ],        
      ),
    );
  }
}