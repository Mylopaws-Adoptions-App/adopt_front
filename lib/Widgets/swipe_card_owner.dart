// import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:mylos_adoption_app/Models/owner_profile.dart';
import 'package:mylos_adoption_app/Widgets/report_button.dart';

class SwipeCard extends StatefulWidget {
  final OwnerProfile ownerProfile;

  SwipeCard({super.key, required this.ownerProfile});

  get id => OwnerProfile;

  @override
  State<SwipeCard> createState() => _SwipeCardState();
}

class _SwipeCardState extends State<SwipeCard> {
  // Animal? _animalType = Animal.DOG;

  @override
  void initState() {
    print('owner profile type');
    print(widget.ownerProfile.data);
    // String ownerDetails = widget.ownerProfile.data;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: BouncingScrollPhysics(),
      child: GestureDetector(
        onTap: () {
          // print(_ownerType.toString() + "<==== Animal Type");
        },
        child: Container(
          // padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
          height: widget.ownerProfile.photos.length > 3
              ? MediaQuery.of(context).size.height * 5.1
              : MediaQuery.of(context).size.height * 4.1,
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10), color: Colors.white),
          child: Column(
            // crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    height: MediaQuery.of(context).size.width * 1.57,
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                        color: Colors.redAccent,

                        //TODO: ASK FOR ANIMAL IMAGE IN API
                        image: DecorationImage(
                            image: Image.network(
                                    widget.ownerProfile.photos[0]['path'])
                                .image,
                            fit: BoxFit.cover),
                        borderRadius: BorderRadius.circular(10)),
                  ),
                  Container(
                    padding: EdgeInsets.all(24),
                    height: MediaQuery.of(context).size.width * 1.57,
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        gradient: LinearGradient(
                            colors: [
                              Colors.transparent,
                              Colors.black.withOpacity(0.65)
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter)),
                    child: Align(
                      alignment: Alignment.bottomLeft,
                      child: Text(
                        widget.ownerProfile.name,
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 24),
                      ),
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 20,
              ),
              SizedBox(
                height: 40,
              ),
              Stack(
                children: [
                  Positioned(
                    top: 15,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 20.0, right: 20),
                      child: Container(
                        padding: EdgeInsets.all(16),
                        width: MediaQuery.of(context).size.width * 0.81,
                        height: 130,
                        decoration: BoxDecoration(
                            color: Color.fromARGB(40, 105, 26, 71),
                            borderRadius: BorderRadius.circular(20),
                            border:
                                Border.all(color: Color(0xff6B1B48), width: 1)),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                        left: 10.0, right: 20, bottom: 30),
                    child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 15,vertical: 2),
                        width: MediaQuery.of(context).size.width,
                        height: 130,
                        decoration: BoxDecoration(
                            color: Color(0xff6B1B48),
                            borderRadius: BorderRadius.circular(20)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 15.0),
                              child: Text(
                                'Q. Are you a previous pet parent?',
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 20.0),
                              child: Text(
                                widget.ownerProfile.data['5']['answer'],
                                // "q1",
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white),
                              ),
                            ),
                          ],
                        )),
                  ),
                ],
              ),
              Stack(
                children: [
                  Positioned(
                    top: 15,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 20.0, right: 20),
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 15,vertical: 2),
                        width: MediaQuery.of(context).size.width * 0.81,
                        height: 130,
                        decoration: BoxDecoration(
                            color: Color.fromARGB(40, 105, 26, 71),
                            borderRadius: BorderRadius.circular(20),
                            border:
                                Border.all(color: Color(0xff6B1B48), width: 1)),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                        left: 10.0, right: 20, bottom: 30),
                    child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 15,vertical: 2),                        width: MediaQuery.of(context).size.width,
                        height: 130,
                        decoration: BoxDecoration(
                            color: Color(0xff6B1B48),
                            borderRadius: BorderRadius.circular(20)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 15.0),
                              child: Text(
                                'Q. Do you live in owned or rented accommodation?',
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 20.0),
                              child: Text(
                                widget.ownerProfile.data['6']['answer'],
                                // "q2",
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white),
                              ),
                            ),
                          ],
                        )),
                  ),
                ],
              ),
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    height: MediaQuery.of(context).size.width * 1.57,
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                        color: Colors.redAccent,

                        //TODO: ASK FOR ANIMAL IMAGE IN API
                        image: DecorationImage(
                            image: Image.network(
                                    widget.ownerProfile.photos[1]['path'])
                                .image,
                            fit: BoxFit.cover),
                        borderRadius: BorderRadius.circular(10)),
                  ),
                  Container(
                    padding: EdgeInsets.all(24),
                    height: MediaQuery.of(context).size.width * 1.57,
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        gradient: LinearGradient(
                            colors: [
                              Colors.transparent,
                              Colors.black.withOpacity(0.65)
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter)),
                    child: Align(
                      alignment: Alignment.bottomLeft,
                      child: Text(
                        widget.ownerProfile.name,
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 24),
                      ),
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 20,
              ),
              Stack(
                children: [
                  Positioned(
                    top: 15,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 20.0, right: 20),
                      child: Container(
                        padding: EdgeInsets.all(16),
                        width: MediaQuery.of(context).size.width * 0.81,
                        height: 130,
                        decoration: BoxDecoration(
                            color: Color.fromARGB(40, 105, 26, 71),
                            borderRadius: BorderRadius.circular(20),
                            border:
                                Border.all(color: Color(0xff6B1B48), width: 1)),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                        left: 10.0, right: 20, bottom: 30),
                    child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 15,vertical: 2),                        width: MediaQuery.of(context).size.width,
                        height: 130,
                        decoration: BoxDecoration(
                            color: Color(0xff6B1B48),
                            borderRadius: BorderRadius.circular(20)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 14.0),
                              child: Text(
                                'Q. Is everyone in your family happy with you bringing a pet home?',
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 14.0),
                              child: Text(
                                widget.ownerProfile.data['7']['answer'],
                                // "q3",
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white),
                              ),
                            ),
                          ],
                        )),
                  ),
                ],
              ),
              Stack(
                children: [
                  Positioned(
                    top: 15,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 20.0, right: 20),
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 15,vertical: 2),                        width: MediaQuery.of(context).size.width * 0.81,
                        height: 140,
                        decoration: BoxDecoration(
                            color: Color.fromARGB(40, 105, 26, 71),
                            borderRadius: BorderRadius.circular(20),
                            border:
                                Border.all(color: Color(0xff6B1B48), width: 1)),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                        left: 10.0, right: 20, bottom: 30),
                    child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 15,vertical: 2),                        width: MediaQuery.of(context).size.width,
                        height: 140,
                        decoration: BoxDecoration(
                            color: Color(0xff6B1B48),
                            borderRadius: BorderRadius.circular(20)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 15.0),
                              child: Text(
                                'Q. Will your pet be mostly indoors or outdoors during the day?',
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 20.0),
                              child: Text(
                                widget.ownerProfile.data['8']['answer'],
                                // "q4",
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white),
                              ),
                            ),
                          ],
                        )),
                  ),
                ],
              ),
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    height: MediaQuery.of(context).size.width * 1.57,
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                        color: Colors.redAccent,

                        //TODO: ASK FOR ANIMAL IMAGE IN API
                        image: DecorationImage(
                            image: Image.network(
                                    widget.ownerProfile.photos[2]['path'])
                                .image,
                            fit: BoxFit.cover),
                        borderRadius: BorderRadius.circular(10)),
                  ),
                  Container(
                    padding: EdgeInsets.all(24),
                    height: MediaQuery.of(context).size.width * 1.57,
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        gradient: LinearGradient(
                            colors: [
                              Colors.transparent,
                              Colors.black.withOpacity(0.65)
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter)),
                    child: Align(
                      alignment: Alignment.bottomLeft,
                      child: Text(
                        widget.ownerProfile.name,
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 24),
                      ),
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 20,
              ),
              Stack(
                children: [
                  Positioned(
                    top: 15,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 20.0, right: 20),
                      child: Container(
                        padding: EdgeInsets.all(16),
                        width: MediaQuery.of(context).size.width * 0.81,
                        height: 140,
                        decoration: BoxDecoration(
                            color: Color.fromARGB(40, 105, 26, 71),
                            borderRadius: BorderRadius.circular(20),
                            border:
                                Border.all(color: Color(0xff6B1B48), width: 1)),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                        left: 10.0, right: 20, bottom: 30),
                    child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 15,vertical: 2),                        width: MediaQuery.of(context).size.width,
                        height: 140,
                        decoration: BoxDecoration(
                            color: Color(0xff6B1B48),
                            borderRadius: BorderRadius.circular(20)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 10.0),
                              child: Text(
                                'Q. In your absence, will you have an arrangement for someone to take care of your pet?',
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 10.0),
                              child: Text(
                                widget.ownerProfile.data['9']['answer'],
                                // "q5",
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white),
                              ),
                            ),
                          ],
                        )),
                  ),
                ],
              ),
              Stack(
                children: [
                  Positioned(
                    top: 15,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 20.0, right: 20),
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 15,vertical: 2),                        width: MediaQuery.of(context).size.width * 0.81,
                        height: 140,
                        decoration: BoxDecoration(
                            color: Color.fromARGB(40, 105, 26, 71),
                            borderRadius: BorderRadius.circular(20),
                            border:
                                Border.all(color: Color(0xff6B1B48), width: 1)),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                        left: 10.0, right: 20, bottom: 30),
                    child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 15,vertical: 2),                        width: MediaQuery.of(context).size.width,
                        height: 140,
                        decoration: BoxDecoration(
                            color: Color(0xff6B1B48),
                            borderRadius: BorderRadius.circular(20)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 10.0),
                              child: Text(
                                'Q. Do you have a rough idea on the expenses incurred to manage a pet?',
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 10.0),
                              child: Text(
                                widget.ownerProfile.data['10']['answer'],
                                // "q6",
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white),
                              ),
                            ),
                          ],
                        )),
                  ),
                ],
              ),
              widget.ownerProfile.photos.length > 3
                  ? Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          height: MediaQuery.of(context).size.width * 1.57,
                          width: MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(
                              color: Colors.redAccent,

                              //TODO: ASK FOR ANIMAL IMAGE IN API
                              image: DecorationImage(
                                  image: Image.network(
                                          widget.ownerProfile.photos[3]['path'])
                                      .image,
                                  fit: BoxFit.cover),
                              borderRadius: BorderRadius.circular(10)),
                        ),
                        Container(
                          padding: EdgeInsets.all(24),
                          height: MediaQuery.of(context).size.width * 1.57,
                          width: MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              gradient: LinearGradient(
                                  colors: [
                                    Colors.transparent,
                                    Colors.black.withOpacity(0.65)
                                  ],
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter)),
                          child: Align(
                            alignment: Alignment.bottomLeft,
                            child: Text(
                              widget.ownerProfile.name,
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 24),
                            ),
                          ),
                        )
                      ],
                    )
                  : Container(),
              widget.ownerProfile.photos.length > 3
                  ? SizedBox(
                      height: 20,
                    )
                  : Container(),
              Stack(
                children: [
                  Positioned(
                    top: 15,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 20.0, right: 20),
                      child: Container(
                        padding: EdgeInsets.all(16),
                        width: MediaQuery.of(context).size.width * 0.81,
                        height: 110,
                        decoration: BoxDecoration(
                            color: Color.fromARGB(40, 105, 26, 71),
                            borderRadius: BorderRadius.circular(20),
                            border:
                                Border.all(color: Color(0xff6B1B48), width: 1)),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                        left: 10.0, right: 20, bottom: 30),
                    child: Container(
                        padding: EdgeInsets.all(16),
                        width: MediaQuery.of(context).size.width,
                        height: 110,
                        decoration: BoxDecoration(
                            color: Color(0xff6B1B48),
                            borderRadius: BorderRadius.circular(20)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 10.0),
                              child: Text(
                                'Q. Do you travel frequently?',
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 20.0),
                              child: Text(
                                widget.ownerProfile.data['11']['answer'],
                                // "q7",
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white),
                              ),
                            ),
                          ],
                        )),
                  ),
                ],
              ),
              Stack(
                children: [
                  Positioned(
                    top: 15,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 20.0, right: 20),
                      child: Container(
                        padding: EdgeInsets.all(16),
                        width: MediaQuery.of(context).size.width * 0.81,
                        height: 165,
                        decoration: BoxDecoration(
                            color: Color.fromARGB(40, 105, 26, 71),
                            borderRadius: BorderRadius.circular(20),
                            border:
                                Border.all(color: Color(0xff6B1B48), width: 1)),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                        left: 10.0, right: 20, bottom: 30),
                    child: Container(
                        padding: EdgeInsets.all(16),
                        width: MediaQuery.of(context).size.width,
                        height: 165,
                        decoration: BoxDecoration(
                            color: Color(0xff6B1B48),
                            borderRadius: BorderRadius.circular(20)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 15.0),
                              child: Text(
                                'Q. Are you okay with a 10-12 year commitment which comes with having a pet in your life?',
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 20.0),
                              child: Text(
                                widget.ownerProfile.data['12']['answer'],
                                // "q8",
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white),
                              ),
                            ),
                          ],
                        )),
                  ),
                ],
              ),
              ReportButton(
                  idToBeReported: widget.ownerProfile.id,
                  nameToBeReported: widget.ownerProfile.name)
            ],
          ),
        ),
      ),
    );
  }
}

class SpecialityChip extends StatelessWidget {
  String? speciality;

  SpecialityChip({super.key, required this.speciality});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 25,
      width: 80,
      decoration: BoxDecoration(
          border: Border.all(color: Colors.black, width: 0.5),
          borderRadius: BorderRadius.circular(4)),
      child: Center(
          child: Text(
        speciality!,
        style: TextStyle(fontSize: 10),
      )),
    );
  }
}
