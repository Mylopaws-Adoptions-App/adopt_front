import 'dart:convert';

import 'package:appinio_swiper/appinio_swiper.dart';
import 'package:flutter/material.dart';
// import 'package:coolicons/coolicons.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart';
// import 'package:icon_forest/don_icons.dart';
import 'package:mylos_adoption_app/Bloc/animal_profile/animal_profile_bloc.dart';
import 'package:mylos_adoption_app/Models/animal_profile.dart';
import 'package:mylos_adoption_app/Widgets/swipe_card.dart';

class Page1 extends StatefulWidget {
  @override
  State<Page1> createState() => _Page1State();
}

enum Role { yes, no }

class _Page1State extends State<Page1> {
  AppinioSwiperController swiperController = AppinioSwiperController();
  bool _isDog = true;
  Animal _animal = Animal.DOG;

  List<Widget> cards = [];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AnimalProfileBloc, AnimalProfileState>(
      builder: (context, state) {
        if(state is AnimalProfilesLoading) {
          return Center(
            child: CircularProgressIndicator(color: Color(0xff691A47),),
          );
        }
        if(state is AnimalProfilesLoaded) {
          print("ANIMAL PROFILES -----> " + state.animalProfiles.toString());

          //TODO: THIS FUNCTIONALITY NEEDS TO BE ADDED IN BLOC AFTER CHANGE IN API FOR ANIMAL TYPE
          // if(_animal == Animal.DOG) {
          //   state.animalProfiles.forEach((animal) {
          //     var animalDetails = animal['data'][13]; //TODO: ASK TO CHANGE THE DATA TO AN OBJECT NOT A STRING
          //     if(animalDetails['1']['answer'] == 'Dog') {
          //       AnimalProfile _animalProfile = AnimalProfile(
          //         id: animal['id'].toString(), 
          //         name: animal['name'], 
          //         video: animal['video'], 
          //         data: animal['data']
          //       );
          //       cards.add(SwipeCard(animalProfile: _animalProfile));
          //     }              
          //   });
          // } else {
          //   state.animalProfiles.forEach((animal) {
          //     var animalDetails = jsonDecode(animal['data']);
          //     if(animalDetails['1']['answer'] == 'Cat') {
          //       AnimalProfile _animalProfile = AnimalProfile(
          //         id: animal['id'].toString(), 
          //         name: animal['name'], 
          //         video: animal['video'], 
          //         data: animal['data']
          //       );
          //       cards.add(SwipeCard(animalProfile: _animalProfile));
          //     }              
          //   });
          // }

          if(_animal == Animal.DOG) {
            cards.clear();
            state.animalProfiles.forEach((animal) {
              var animalDetails = animal['data'][13];
              if(animalDetails == 'D') {
                AnimalProfile _animalProfile = AnimalProfile(
                  id: animal['id'].toString(), 
                  name: animal['name'], 
                  video: animal['video'], 
                  data: animal['data']
                );
                cards.add(SwipeCard(animalProfile: _animalProfile));
              }              
            });
          } else {
            cards.clear();
            state.animalProfiles.forEach((animal) {
              var animalDetails = animal['data'][13];
              if(animalDetails == 'C') {
                AnimalProfile _animalProfile = AnimalProfile(
                  id: animal['id'].toString(), 
                  name: animal['name'], 
                  video: animal['video'], 
                  data: animal['data']
                );
                cards.add(SwipeCard(animalProfile: _animalProfile));
              }              
            });
          }

          return Scaffold(            
            body: SingleChildScrollView(
              child: Stack(
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.height,
                    width: MediaQuery.of(context).size.width,
                  ),
                  Positioned(
                    top: MediaQuery.of(context).size.height * (76 / 844),
                    left: (20.89 / 390) * MediaQuery.of(context).size.width,
                    child: IconButton(
                        onPressed: () {
                          setState(() {
                            swiperController.unswipe();
                          });
                        },
                        icon: Icon(Icons.refresh_sharp)),
                  ),
                  Positioned(
                    top: MediaQuery.of(context).size.height * (76 / 844),
                    left: (65.81 / 390) * MediaQuery.of(context).size.width,
                    child:
                        IconButton(onPressed: () {                          
                          print("STATE ANIMAL PROFILES -----> " + state.animalProfiles.toString());
                        }, 
                        // icon: Icon(DonIcons.filter_o)),
                        icon: Icon(Icons.filter))
                  ),
                  Positioned(
                    top: MediaQuery.of(context).size.height * (76 / 844),
                    left: (336 / 390) * MediaQuery.of(context).size.width,
                    child: IconButton(
                        onPressed: () {
                          showModalBottomSheet(
                            context: context,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(40.0),
                              topRight: Radius.circular(40.0),
                            )),
                            builder: (context) => StatefulBuilder(
                                builder: (context, StateSetter setModalState) {
                              return SingleChildScrollView(
                                child: Container(
                                  padding: EdgeInsets.all(25.0),
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(40.0),
                                        topRight: Radius.circular(40.0),
                                      )),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.stretch,
                                    children: [
                                      Stack(children: [
                                        SizedBox(
                                          height:
                                              MediaQuery.of(context).size.height,
                                          width: MediaQuery.of(context).size.width,
                                        ),
                                        Positioned(
                                            top:
                                                MediaQuery.of(context).size.height *
                                                    (80 / 844),
                                            left: (10 / 390) *
                                                MediaQuery.of(context).size.width,
                                            child: Text(
                                              'Want to change ?',
                                              style: TextStyle(
                                                fontSize: 24,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            )),
                                        Positioned(
                                            top:
                                                MediaQuery.of(context).size.height *
                                                    (120 / 844),
                                            left: (10 / 390) *
                                                MediaQuery.of(context).size.width,
                                            child: Text(
                                              'you can change your selection any time',
                                              style: TextStyle(
                                                color: Color(0xff999999),
                                                fontSize: 12,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            )),
                                        Positioned(
                                          top: MediaQuery.of(context).size.height *
                                              (30 / 844),
                                          left: (300 / 390) *
                                              MediaQuery.of(context).size.width,
                                          child: IconButton(
                                              onPressed: () {
                                                Navigator.pop(context);
                                              },
                                              icon: Icon(Icons.close)),
                                        ),
                                        Positioned(
                                          top: MediaQuery.of(context).size.height *
                                              (170 / 844),
                                          left: (1 / 390) *
                                              MediaQuery.of(context).size.width,
                                          child: Column(
                                            children: <Widget>[
                                              Container(
                                                height: 60,
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width -
                                                    50,
                                                decoration: BoxDecoration(
                                                    color: !_isDog
                                                        ? Color(0xff691A47)
                                                        : Colors.white,
                                                    borderRadius:
                                                        BorderRadius.circular(8),
                                                    border: Border.all(
                                                        width: 2,
                                                        color: Color(0xff691A47))),
                                                child: Row(
                                                  children: [
                                                    Radio(
                                                      activeColor: Colors.white,
                                                      value: Animal.CAT,
                                                      groupValue: _animal,
                                                      onChanged: (Animal? value) {
                                                        print(cards);
                                                        setState(() {
                                                          cards.clear();
                                                          _animal = value!;
                                                          _isDog = false;
                                                        });
                                                        setModalState(() {
                                                          cards.clear();
                                                          _animal = value!;
                                                          _isDog = false;
                                                        });
                                                      },
                                                    ),
                                                    Text(
                                                      "Cat",
                                                      style: TextStyle(
                                                          color: !_isDog
                                                              ? Colors.white
                                                              : Color(0xff333333),
                                                          fontSize: 16,
                                                          fontFamily: 'Inter',
                                                          fontWeight:
                                                              FontWeight.w400),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              SizedBox(
                                                height: 12,
                                              ),
                                              Container(
                                                height: 60,
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width -
                                                    50,
                                                decoration: BoxDecoration(
                                                    color: _isDog
                                                        ? Color(0xff691A47)
                                                        : Colors.white,
                                                    borderRadius:
                                                        BorderRadius.circular(8),
                                                    border: Border.all(
                                                        width: 2,
                                                        color: Color(0xff691A47))),
                                                child: Row(
                                                  children: [
                                                    Radio(
                                                      activeColor: Colors.white,
                                                      value: Animal.DOG,
                                                      groupValue: _animal,
                                                      onChanged: (Animal? value) {
                                                        print(cards);
                                                        setState(() {
                                                          cards.clear();
                                                          _animal = value!;
                                                          _isDog = true;
                                                        });
                                                        setModalState(() {
                                                          cards.clear();
                                                          _animal = value!;
                                                          _isDog = true;
                                                        });
                                                      },
                                                    ),
                                                    Text(
                                                      "Dog",
                                                      style: TextStyle(
                                                          color: _isDog
                                                              ? Colors.white
                                                              : Color(0xff333333),
                                                          fontSize: 16,
                                                          fontFamily: 'Inter',
                                                          fontWeight:
                                                              FontWeight.w400),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ]),
                                    ],
                                  ),
                                ),
                              );
                            }),
                          );
                        },
                        // icon: Icon(Coolicons.hamburger)),
                        icon: Icon(Icons.more_horiz)),
                  ),
                  Positioned(
                    top: MediaQuery.of(context).size.height * (100 / 844),
                    left: 18,
                    child: SizedBox(
                      height: MediaQuery.of(context).size.height * 0.8,
                      width: MediaQuery.of(context).size.width - 32,
                      child: AppinioSwiper(
                        cards: cards,
                        controller: swiperController,
                        onSwipe: (int index, AppinioSwiperDirection direction) {
                          // print("LENGTH ------> " + cards.length.toString());
                          if (direction == AppinioSwiperDirection.right) {
                            print("RIGHT SWIPED");
                          } else {
                            print("LEFT SWIPED");
                          }
                        },
                      ),
                    ),
                  ),
                  Positioned(
                    top: MediaQuery.of(context).size.height * (400 / 844),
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
                                child: Image.asset(
                                  "images/left_swipe.png",
                                  height: 30,
                                  width: 30,
                                  color: Colors.grey[600],
                                )),
                            GestureDetector(
                                onTap: () {
                                  setState(() {
                                    swiperController.swipeRight();
                                  });
                                },
                                child: Image.asset(
                                  "images/right_swipe.png",
                                  height: 30,
                                  width: 30,
                                  color: Colors.grey[600],
                                )),
                          ],
                        )),
                  ),
                ],
              ),
            ),
          );
        } else {
          return Center(
            child: Text("Something went wrong"),
          );
        }       
      },
    );
  }
}
