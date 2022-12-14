import 'dart:convert';
// import 'dart:ffi';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

import 'package:appinio_swiper/appinio_swiper.dart';
import 'package:flutter/material.dart';
// import 'package:coolicons/coolicons.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:keyboard_dismisser/keyboard_dismisser.dart';
// import 'package:http/http.dart';
// import 'package:icon_forest/don_icons.dart';
import 'package:mylos_adoption_app/Bloc/owner_profile/owner_profile_bloc.dart';
import 'package:mylos_adoption_app/Models/owner_profile.dart';
import 'package:mylos_adoption_app/Pages/MatchedPage.dart';
import 'package:mylos_adoption_app/Pages/PetQuestionaire/PageViewPet.dart';
import 'package:mylos_adoption_app/Widgets/swipe_card_owner.dart';

class Page1Owner extends StatefulWidget {
  @override
  State<Page1Owner> createState() => _Page1OwnerState();
}

enum Role { yes, no }

class _Page1OwnerState extends State<Page1Owner> {
  AppinioSwiperController swiperController = AppinioSwiperController();

  List<Widget> cards = [];
  List ids = [];
  List ownphoto = [];
  void checkmatch(String id) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: 'token');
    var image = await storage.read(key: 'photo');
    print('image');
    print(image);
    var headers = {'Authorization': 'token $token'};

    print('in page owner');
    print(token);
    print(id);
    var request = http.MultipartRequest('POST',
        Uri.parse('http://35.154.38.236:1337/api/swipe/add_owner/$id/'));

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    if (response.statusCode == 200) {
      var checkresponse = await response.stream.bytesToString();
      var jsonresponse = jsonDecode(checkresponse);
      // print(await response.stream.bytesToString());
      print(jsonresponse);
      if (jsonresponse['message'] == 'Person Matched') {
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => MatchedPage(
                    Owner: jsonresponse['pets'][0]['photo'][0]['path'],
                    type: true,
                    img: '$image',
                    // pet: ownImage,
                  )),
        );
      }
    } else {
      print(response.reasonPhrase);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OwnerProfileBloc, OwnerProfileState>(
      builder: (context, state) {
        if (state is OwnerProfilesLoading) {
          return Center(
            child: CircularProgressIndicator(
              color: Color(0xff691A47),
            ),
          );
        }
        if (state is OwnerProfilesLoaded) {
          print("Owner PROFILES -----> " + state.ownerProfiles.toString());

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
          state.ownerProfiles.forEach((owner) {
            if (owner['data'] != null) {
              print(owner['data']['1']);
              OwnerProfile _ownerProfile = OwnerProfile(
                  id: owner['user'].toString(),
                  name: owner['data']['1']['answer'],
                  photos: owner['photo'],
                  data: owner['data']);
              cards.add(SwipeCard(ownerProfile: _ownerProfile));
              ids.add(_ownerProfile.id);
              // ownphoto.add(_ownerProfile.photos[0]['path']);
              print(ids);
            }
          });
          print(ids.reversed);

          return KeyboardDismisser(
            child: Scaffold(
              body: Stack(
                children: [
                  Container(
                    height: MediaQuery.of(context).size.height,
                    width: MediaQuery.of(context).size.width,
                  ),
                  Positioned(
                      top: MediaQuery.of(context).size.height * 0.45,
                      left: MediaQuery.of(context).size.width * (8 / 40),
                      child: Container(
                        child: Text(
                          'No one left to swipe.\n Please click refresh button on top left.',
                          textAlign: TextAlign.center,
                        ),
                      )),
                  Positioned(
                    top: MediaQuery.of(context).size.height * (46 / 844),
                    left: (20.89 / 390) * MediaQuery.of(context).size.width,
                    child: IconButton(
                        onPressed: () {
                          setState(() {});
                        },
                        icon: Icon(Icons.refresh_sharp)),
                  ),
                  Positioned(
                      top: MediaQuery.of(context).size.height * (56 / 844),
                      left: (310.89 / 390) * MediaQuery.of(context).size.width,
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => PetQuestionPages()),
                          );
                        },
                        child: SizedBox(
                            width: 30,
                            child: Image.asset('images/add_pet.png')),
                      )),
                  Positioned(
                    top: MediaQuery.of(context).size.height * (70 / 844),
                    child: SizedBox(
                      height: MediaQuery.of(context).size.height * 0.9,
                      width: MediaQuery.of(context).size.width,
                      child: AppinioSwiper(
                        cards: cards,
                        controller: swiperController,
                        onSwipe: (int index, AppinioSwiperDirection direction) {
                          // print("LENGTH ------> " + cards.length.toString());

                          if (direction == AppinioSwiperDirection.right) {
                            print("RIGHT SWIPED");
                            print(index);
                            checkmatch(ids[index]);
                            print(ids[index]);
                          } else {
                            print("LEFT SWIPED");
                          }
                        },
                      ),
                    ),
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
