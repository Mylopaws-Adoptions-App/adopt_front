import 'package:flutter/material.dart';
import 'package:mylos_adoption_app/Models/animal_profile.dart';
import 'package:mylos_adoption_app/Widgets/report_button.dart';

class SwipeCard extends StatefulWidget {
  final AnimalProfile animalProfile;

  SwipeCard({super.key, required this.animalProfile});

  get id => AnimalProfile;

  @override
  State<SwipeCard> createState() => _SwipeCardState();
}

class _SwipeCardState extends State<SwipeCard> {
  Animal? _animalType = Animal.DOG;

  @override
  void initState() {
    print('animal profile type');
    print(widget.animalProfile.data);
    String animalDetails = widget.animalProfile.data['5']['answer'];
    setState(() {
      _animalType = animalDetails == "Cat"
          ? Animal.CAT
          : Animal.DOG; //TODO: To be changed after api change
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: BouncingScrollPhysics(),
      child: GestureDetector(
        onTap: () {
          print(_animalType.toString() + "<==== Animal Type");
        },
        child: Container(
          // padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
          height: widget.animalProfile.photos.length > 3
              ? MediaQuery.of(context).size.height * 5.5
              : MediaQuery.of(context).size.height * 4.4,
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
                                    widget.animalProfile.photos[0]['path'])
                                .image,
                            fit: BoxFit.cover),
                        // image: DecorationImage(
                        //   image: AssetImage(widget.animalProfile.imageList![0]),
                        //   fit: BoxFit.cover
                        // ),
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
                        widget.animalProfile.name,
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
              // Padding(
              //   padding: const EdgeInsets.symmetric(horizontal: 10.0),
              //   child: Text(
              //     widget.animalProfile.data['6']['answer'],
              //     textAlign: TextAlign.center,
              //     // style: TextStyle(

              //     // ),
              //   ),
              // ),
              SizedBox(
                height: 40,
              ),
              // Align(
              //   alignment: Alignment.centerLeft,
              //   child: Padding(
              //     padding: const EdgeInsets.symmetric(horizontal: 20.0),
              //     child: Text(
              //       "Speciality",
              //       style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              //     ),
              //   ),
              // ),
              // SizedBox(
              //   height: 30,
              // ),
              // // Specialities
              // Column(
              //   children: [
              //     Row(
              //       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              //       children: [
              //         SpecialityChip(
              //             speciality:
              //                 "Age : ${widget.animalProfile.data['3']['answer']}"),
              //         SpecialityChip(
              //             speciality:
              //                 "Vaccinated : ${widget.animalProfile.data['6']['answer']}"),
              //         SpecialityChip(
              //             speciality:
              //                 "Dewormed : ${widget.animalProfile.data['7']['answer']}"),
              //       ],
              //     ),
              //     SizedBox(
              //       height: 20,
              //     ),
              //     Row(
              //       mainAxisAlignment: MainAxisAlignment.center,
              //       children: [
              //         SpecialityChip(
              //             speciality:
              //                 "Type : ${widget.animalProfile.data['1']['answer']}"),
              //         SizedBox(
              //           width: 12,
              //         ),
              //         SpecialityChip(speciality: "+"),
              //       ],
              //     )
              //   ],
              // ),
              // SizedBox(
              //   height: 20,
              // ),
              Stack(
                children: [
                  Positioned(
                    top: 15,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 20.0, right: 20),
                      child: Container(
                        padding: EdgeInsets.all(16),
                        width: MediaQuery.of(context).size.width * 0.81,
                        height: 150,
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
                        height: 150,
                        decoration: BoxDecoration(
                            color: Color(0xff6B1B48),
                            borderRadius: BorderRadius.circular(20)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 15.0),
                              child: Text(
                                'Q. Tell us a bit about the history of the pup/kitten',
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 20.0),
                              child: Text(
                                widget.animalProfile.data['12']['answer'],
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
                        padding: EdgeInsets.all(16),
                        width: MediaQuery.of(context).size.width,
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
                                'Q. Does the pawchild have separation anxiety from you?',
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 20.0),
                              child: Text(
                                widget.animalProfile.data['17']['answer'],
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
                                    widget.animalProfile.photos[1]['path'])
                                .image,
                            fit: BoxFit.cover),
                        // image: DecorationImage(
                        //   image: AssetImage(widget.animalProfile.imageList![0]),
                        //   fit: BoxFit.cover
                        // ),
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
                        widget.animalProfile.name,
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
                        height: 150,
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
                        height: 150,
                        decoration: BoxDecoration(
                            color: Color(0xff6B1B48),
                            borderRadius: BorderRadius.circular(20)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 15.0),
                              child: Text(
                                'Q. Is the pup/kitten friendly with other animals?',
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 20.0),
                              child: Text(
                                widget.animalProfile.data['13']['answer'],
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
                        height: 150,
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
                        height: 150,
                        decoration: BoxDecoration(
                            color: Color(0xff6B1B48),
                            borderRadius: BorderRadius.circular(20)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 15.0),
                              child: Text(
                                'Q. Is the pup/kitten child friendly / stranger friendly?',
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 20.0),
                              child: Text(
                                widget.animalProfile.data['15']['answer'],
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
                                    widget.animalProfile.photos[2]['path'])
                                .image,
                            fit: BoxFit.cover),
                        // image: DecorationImage(
                        //   image: AssetImage(widget.animalProfile.imageList![0]),
                        //   fit: BoxFit.cover
                        // ),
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
                        widget.animalProfile.name,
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
                        height: 115,
                        decoration: BoxDecoration(
                            color: Color(0xff6B1B48),
                            borderRadius: BorderRadius.circular(20)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 15.0),
                              child: Text(
                                'Q. Is the pawchild trained?',
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 20.0),
                              child: Text(
                                widget.animalProfile.data['16']['answer'],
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
                        padding: EdgeInsets.all(16),
                        width: MediaQuery.of(context).size.width,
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
                                'Q. What is his/her favourite food?',
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 20.0),
                              child: Text(
                                widget.animalProfile.data['14']['answer'],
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
              widget.animalProfile.photos.length > 3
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
                                  image: Image.network(widget
                                          .animalProfile.photos[0]['path'])
                                      .image,
                                  fit: BoxFit.cover),
                              // image: DecorationImage(
                              //   image: AssetImage(widget.animalProfile.imageList![0]),
                              //   fit: BoxFit.cover
                              // ),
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
                              widget.animalProfile.name,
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
              widget.animalProfile.photos.length > 3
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
                        height: 116,
                        decoration: BoxDecoration(
                            color: Color(0xff6B1B48),
                            borderRadius: BorderRadius.circular(20)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 15.0),
                              child: Text(
                                'Q. Vaccinated?',
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 20.0),
                              child: Text(
                                widget.animalProfile.data['10']['answer'],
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
                        height: 120,
                        decoration: BoxDecoration(
                            color: Color(0xff6B1B48),
                            borderRadius: BorderRadius.circular(20)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 15.0),
                              child: Text(
                                'Q. Dewormed?',
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 20.0),
                              child: Text(
                                widget.animalProfile.data['11']['answer'],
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
                                'Q. If the pup/kitten is outdoors, will he/she be independent or dependent on the pet parent?',
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 20.0),
                              child: Text(
                                widget.animalProfile.data['18']['answer'],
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
                        height: 150,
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
                        height: 150,
                        decoration: BoxDecoration(
                            color: Color(0xff6B1B48),
                            borderRadius: BorderRadius.circular(20)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 15.0),
                              child: Text(
                                'Q. Any other behavioral traits you would like to mention?',
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 20.0),
                              child: Text(
                                widget.animalProfile.data['19'] == null ?"": widget.animalProfile.data['19']['answer'],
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
              ReportButton(idToBeReported: widget.animalProfile.id,nameToBeReported:widget.animalProfile.name)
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
