// import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:mylos_adoption_app/Models/owner_profile.dart';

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
          padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
          height: MediaQuery.of(context).size.height * 0.9,
          width: MediaQuery.of(context).size.width - 32,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10), color: Colors.white),
          child: Column(
            // crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    height: 280,
                    width: 280,
                    decoration: BoxDecoration(
                        color: Colors.redAccent,

                        //TODO: ASK FOR ANIMAL IMAGE IN API
                        image: DecorationImage(
                            image: Image.network(
                                    widget.ownerProfile.photos[0]['path'])
                                .image,
                            fit: BoxFit.cover),
                        // image: DecorationImage(
                        //   image: AssetImage(widget.animalProfile.imageList![0]),
                        //   fit: BoxFit.cover
                        // ),
                        borderRadius: BorderRadius.circular(20)),
                  ),
                  Container(
                    padding: EdgeInsets.all(24),
                    height: 280,
                    width: 280,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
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
                            fontSize: 16),
                      ),
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 40,
              ),
              Text(
                widget.ownerProfile.data['7']['answer'],
                textAlign: TextAlign.center,
                // style: TextStyle(

                // ),
              ),
              SizedBox(
                height: 40,
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Speciality",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(
                height: 30,
              ),
              // Specialities
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      SpecialityChip(
                          speciality:
                              "Age : ${widget.ownerProfile.data['2']['answer']}"),
                      SpecialityChip(
                          speciality:
                              "Allergy? : ${widget.ownerProfile.data['4']['answer']}"),
                      SpecialityChip(
                          speciality:
                              "Pet Tied? : ${widget.ownerProfile.data['5']['answer']}"),
                    ],
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SpecialityChip(
                          speciality:
                              "Commitment:${widget.ownerProfile.data['6']['answer']}"),
                      SizedBox(
                        width: 12,
                      ),
                      SpecialityChip(
                          speciality:
                              "${widget.ownerProfile.data['8']['answer']}"),
                    ],
                  )
                ],
              ),
              SizedBox(
                height: 20,
              ),
              Container(
                  padding: EdgeInsets.all(16),
                  width: 330,
                  height: 177,
                  decoration: BoxDecoration(
                      color: Color(0xff6B1B48),
                      borderRadius: BorderRadius.circular(20)),
                  child: GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    children: [
                      Container(
                        child: Image.network(
                            widget.ownerProfile.photos[1]['path']),
                      ),
                      Container(
                        child: Image.network(
                            widget.ownerProfile.photos[2]['path']),
                      )
                    ],
                  ))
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
