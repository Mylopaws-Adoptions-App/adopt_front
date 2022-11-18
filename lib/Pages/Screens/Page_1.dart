import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

import 'package:appinio_swiper/appinio_swiper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mylos_adoption_app/Bloc/animal_profile/animal_profile_bloc.dart';
import 'package:mylos_adoption_app/Models/animal_profile.dart';
import 'package:mylos_adoption_app/Pages/MatchedPage.dart';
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
  List ids = [];
  List ownphotos = [];

  void checkmatch(String id, String ownImage) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: 'token');
    var headers = {'Authorization': 'token $token'};
    print('in page 1');
    print(token);
    var request = http.MultipartRequest(
        'POST', Uri.parse('http://35.154.38.236:1337/api/swipe/add_pet/$id/'));

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    if (response.statusCode == 200) {
      var checkresponse = await response.stream.bytesToString();
      var jsonresponse = jsonDecode(checkresponse);
      // print(await response.stream.bytesToString());
      print(jsonresponse);
      if (jsonresponse['message'] == 'Pet Matched') {
        var image = jsonresponse['pets'][0]['photo'][0]['path'];
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => MatchedPage(
                    Owner: image,
                    pet: ownImage,
                  )),
        );
      }
    } else {
      print(response.reasonPhrase);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AnimalProfileBloc, AnimalProfileState>(
      builder: (context, state) {
        if (state is AnimalProfilesLoading) {
          return Center(
            child: CircularProgressIndicator(
              color: Color(0xff691A47),
            ),
          );
        }
        if (state is AnimalProfilesLoaded) {
          print("ANIMAL PROFILES -----> " + state.animalProfiles.toString());

          // state.animalProfiles.forEach((animal) {
          //   AnimalProfile _animalProfile = AnimalProfile(
          //       id: animal['id'].toString(),
          //       name: animal['name'],
          //       video: animal['video'],
          //       data: animal['data']['1']['answer']);
          //   cards.add(SwipeCard(animalProfile: _animalProfile));
          // });

          // print("TOTAL ANIMALS ----> " + cards.length.toString());
          //TODO: THIS FUNCTIONALITY NEEDS TO BE ADDED IN BLOC AFTER CHANGE IN API FOR ANIMAL TYPE
          if (_animal == Animal.DOG) {
            state.animalProfiles.forEach((animal) {
              print('shiv');
              print(animal['photo']);
              print(animal['data']);

              print(animal['data']['1']['answer']);
              if (animal['data']['1']['answer'] == 'Dog') {
                print('this is dog');
                AnimalProfile _animalProfile = AnimalProfile(
                    id: animal['id'].toString(),
                    name: animal['name'],
                    video: animal['video'],
                    photos: animal['photo'],
                    data: animal['data']);
                cards.add(SwipeCard(animalProfile: _animalProfile));
                ids.add(_animalProfile.id);
                print(ids);
              }
            });
            print(ids.reversed);
          } else if (_animal == Animal.CAT) {
            state.animalProfiles.forEach((animal) {
              if (animal['data']['1']['answer'] == 'Cat') {
                print('this is cat');
                AnimalProfile _animalProfile = AnimalProfile(
                    id: animal['id'].toString(),
                    name: animal['data']['2']['answer'],
                    video: animal['video'],
                    photos: animal['photo'],
                    data: animal['data']);
                cards.add(SwipeCard(animalProfile: _animalProfile));
                ids.add(_animalProfile.id);
                ownphotos.add(_animalProfile.photos[0]['path']);
                print(ids);
              }
            });
            print(ids);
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
                      child: IconButton(
                          onPressed: () {
                            // print("STATE ANIMAL PROFILES -----> " +
                            //     state.animalProfiles.toString());
                          },
                          // icon: Icon(DonIcons.filter_o)),
                          icon: Icon(Icons.filter))),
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      Stack(children: [
                                        SizedBox(
                                          height: MediaQuery.of(context)
                                              .size
                                              .height,
                                          width:
                                              MediaQuery.of(context).size.width,
                                        ),
                                        Positioned(
                                            top: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                (80 / 844),
                                            left: (10 / 390) *
                                                MediaQuery.of(context)
                                                    .size
                                                    .width,
                                            child: Text(
                                              'Want to change ?',
                                              style: TextStyle(
                                                fontSize: 24,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            )),
                                        Positioned(
                                            top: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                (120 / 844),
                                            left: (10 / 390) *
                                                MediaQuery.of(context)
                                                    .size
                                                    .width,
                                            child: Text(
                                              'you can change your selection any time',
                                              style: TextStyle(
                                                color: Color(0xff999999),
                                                fontSize: 12,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            )),
                                        Positioned(
                                          top: MediaQuery.of(context)
                                                  .size
                                                  .height *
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
                                          top: MediaQuery.of(context)
                                                  .size
                                                  .height *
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
                                                        BorderRadius.circular(
                                                            8),
                                                    border: Border.all(
                                                        width: 2,
                                                        color:
                                                            Color(0xff691A47))),
                                                child: Row(
                                                  children: [
                                                    Radio(
                                                      activeColor: Colors.white,
                                                      value: Animal.CAT,
                                                      groupValue: _animal,
                                                      onChanged:
                                                          (Animal? value) {
                                                        // print(cards);
                                                        setState(() {
                                                          cards.clear();
                                                          ids.clear();
                                                          _animal = value!;
                                                          _isDog = false;
                                                        });
                                                        setModalState(() {
                                                          cards.clear();
                                                          ids.clear();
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
                                                              : Color(
                                                                  0xff333333),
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
                                                        BorderRadius.circular(
                                                            8),
                                                    border: Border.all(
                                                        width: 2,
                                                        color:
                                                            Color(0xff691A47))),
                                                child: Row(
                                                  children: [
                                                    Radio(
                                                      activeColor: Colors.white,
                                                      value: Animal.DOG,
                                                      groupValue: _animal,
                                                      onChanged:
                                                          (Animal? value) {
                                                        // print(cards);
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
                                                              : Color(
                                                                  0xff333333),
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
                            print(index);
                            checkmatch(ids[index], ownphotos[index]);
                            print(ids[index]);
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
