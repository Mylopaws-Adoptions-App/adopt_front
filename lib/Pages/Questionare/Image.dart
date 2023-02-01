import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

class ImagePage extends StatefulWidget {
  PageController controller;
  List data;
  bool type;
  List data2;
  int id;
  String question;

  ImagePage(
      {required this.controller,
      required this.id,
      required this.data,
      required this.data2,
      required this.question,
      required this.type});

  @override
  State<ImagePage> createState() => _ImagePageState();
}

class _ImagePageState extends State<ImagePage> {
  final ImagePicker _picker = ImagePicker();
  late String image;
  bool isC1 = false;
  String image1 = '';
  bool isC2 = false;
  String image2 = '';
  bool isC3 = false;
  String image3 = '';
  bool isC4 = false;
  String image4 = '';
  bool isBack = false;
  int numImage = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
            ),
            Positioned(
              top: MediaQuery.of(context).size.height * (105 / 844),
              left: (20 / 390) * MediaQuery.of(context).size.width,
              child: IconButton(
                  onPressed: () {
                    widget.controller.previousPage(
                      duration: Duration(milliseconds: 500),
                      curve: Curves.easeIn,
                    );
                  },
                  icon: Icon(Icons.arrow_back)),
            ),
            Positioned(
              top: MediaQuery.of(context).size.height * (165 / 844),
              left: (25 / 390) * MediaQuery.of(context).size.width,
              right: (25 / 390) * MediaQuery.of(context).size.width,
              child: Container(
                height: MediaQuery.of(context).size.height * (680 / 844),
                width: MediaQuery.of(context).size.width,
                child: ListView(
                  physics: BouncingScrollPhysics(),
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal:
                              (20 / 390) * MediaQuery.of(context).size.width),
                      child: SizedBox(
                        width: (320 / 390) * MediaQuery.of(context).size.width,
                        child: Text(
                          widget.question,
                          style: TextStyle(
                              color: Color(0xff333333),
                              fontSize: (40 / 390) *
                                  MediaQuery.of(context).size.width,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                        top: MediaQuery.of(context).size.height * (10 / 844),
                        left: (25 / 390) * MediaQuery.of(context).size.width,
                      ),
                      child: Text(
                        widget.id < 5
                            ? widget.type
                                ? '* 1 mandatory'
                                : '* 3 mandatory'
                            : '* 3 mandatory',
                        style: TextStyle(
                            color: Color(0xffB3B3B3),
                            fontSize: 12,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w400),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                        top: MediaQuery.of(context).size.height * (50 / 844),
                        left: (70 / 390) * MediaQuery.of(context).size.width,
                        right: (70 / 390) * MediaQuery.of(context).size.width,
                      ),
                      child: GestureDetector(
                        onTap: () async {
                          final XFile? photo = await _picker.pickImage(
                              source: ImageSource.gallery, imageQuality: 20);
                          image = photo!.path;
                          final String path =
                              (await getApplicationDocumentsDirectory()).path;
                          final fileName = (image.split('/').last);
                          await photo.saveTo('$path/$fileName');
                          setState(() {
                            isC1 = true;
                            image1 = '$image';
                            // widget.data.add(image1);
                            if (widget.type && widget.id < 5) {
                              widget.data2.add('$path/$fileName');
                            } else {
                              widget.data.add('$path/$fileName');
                            }
                            numImage = numImage + 1;
                          });
                        },
                        child: Container(
                          height:
                              MediaQuery.of(context).size.height * (200 / 844),
                          width:
                              MediaQuery.of(context).size.width * (200 / 390),
                          decoration: BoxDecoration(
                            color: Color(0xffE6E6E6),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Center(
                            child: isC1
                                ? Image.file(File('$image1'))
                                : Image(
                                    image: AssetImage("images/image_page.png"),
                                    width: (25 / 390) *
                                        MediaQuery.of(context).size.width,
                                  ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                          top: MediaQuery.of(context).size.height * (40 / 844),
                          bottom:
                              MediaQuery.of(context).size.height * (50 / 844)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          !widget.type || widget.id > 5
                              ? GestureDetector(
                                  onTap: () async {
                                    final XFile? photo =
                                        await _picker.pickImage(
                                            source: ImageSource.gallery,
                                            imageQuality: 20);
                                    image = photo!.path;
                                    final String path =
                                        (await getApplicationDocumentsDirectory())
                                            .path;
                                    final fileName = (image.split('/').last);
                                    await photo.saveTo('$path/$fileName');
                                    setState(() {
                                      isC2 = true;
                                      image2 = '$image';
                                      // widget.data.add(image2);
                                      if (widget.type && widget.id < 5) {
                                        widget.data2.add('$path/$fileName');
                                      } else {
                                        widget.data.add('$path/$fileName');
                                      }
                                      numImage = numImage + 1;
                                    });
                                  },
                                  child: Container(
                                    height: MediaQuery.of(context).size.height *
                                        (100 / 844),
                                    width: MediaQuery.of(context).size.width *
                                        (100 / 390),
                                    decoration: BoxDecoration(
                                      color: Color(0xffE6E6E6),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Center(
                                      child: isC2
                                          ? Image.file(File('$image2'))
                                          : Image(
                                              image: AssetImage(
                                                  "images/image_page.png"),
                                              width: (12.5 / 390) *
                                                  MediaQuery.of(context)
                                                      .size
                                                      .width,
                                            ),
                                    ),
                                  ),
                                )
                              : Container(),
                          !widget.type || widget.id > 5
                              ? GestureDetector(
                                  onTap: () async {
                                    final XFile? photo =
                                        await _picker.pickImage(
                                            source: ImageSource.gallery,
                                            imageQuality: 20);
                                    image = photo!.path;
                                    final String path =
                                        (await getApplicationDocumentsDirectory())
                                            .path;
                                    final fileName = (image.split('/').last);
                                    await photo.saveTo('$path/$fileName');
                                    setState(() {
                                      isC3 = true;
                                      image3 = '$image';
                                      // widget.data.add(image3);
                                      if (widget.type && widget.id < 5) {
                                        widget.data2.add('$path/$fileName');
                                      } else {
                                        widget.data.add('$path/$fileName');
                                      }
                                      numImage = numImage + 1;
                                    });
                                  },
                                  child: Container(
                                    height: MediaQuery.of(context).size.height *
                                        (100 / 844),
                                    width: MediaQuery.of(context).size.width *
                                        (100 / 390),
                                    decoration: BoxDecoration(
                                      color: Color(0xffE6E6E6),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Center(
                                      child: isC3
                                          ? Image.file(File('$image3'))
                                          : Image(
                                              image: AssetImage(
                                                  "images/image_page.png"),
                                              width: (12.5 / 390) *
                                                  MediaQuery.of(context)
                                                      .size
                                                      .width,
                                            ),
                                    ),
                                  ),
                                )
                              : Container(),
                          !widget.type || widget.id > 5
                              ? GestureDetector(
                                  onTap: () async {
                                    final XFile? photo =
                                        await _picker.pickImage(
                                            source: ImageSource.gallery,
                                            imageQuality: 20);
                                    image = photo!.path;
                                    final String path =
                                        (await getApplicationDocumentsDirectory())
                                            .path;
                                    final fileName = (image.split('/').last);
                                    await photo.saveTo('$path/$fileName');
                                    setState(() {
                                      isC4 = true;
                                      image4 = '$image';
                                      // widget.data.add(image4);
                                      if (widget.type && widget.id < 5) {
                                        widget.data2.add('$path/$fileName');
                                      } else {
                                        widget.data.add('$path/$fileName');
                                      }
                                      numImage = numImage + 1;
                                    });
                                  },
                                  child: Container(
                                    height: MediaQuery.of(context).size.height *
                                        (100 / 844),
                                    width: MediaQuery.of(context).size.width *
                                        (100 / 390),
                                    decoration: BoxDecoration(
                                      color: Color(0xffE6E6E6),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Center(
                                      child: isC4
                                          ? Image.file(File('$image4'))
                                          : Image(
                                              image: AssetImage(
                                                  "images/image_page.png"),
                                              width: (12.5 / 390) *
                                                  MediaQuery.of(context)
                                                      .size
                                                      .width,
                                            ),
                                    ),
                                  ),
                                )
                              : Container(),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                          left: (40 / 390) * MediaQuery.of(context).size.width,
                          right:
                              (40 / 390) * MediaQuery.of(context).size.width),
                      child: SizedBox(
                        height: MediaQuery.of(context).size.height * (50 / 844),
                        width: MediaQuery.of(context).size.width * (260 / 390),
                        child: ElevatedButton(
                          onPressed: () {
                            print(widget.data);
                            print(numImage);
                            if (!widget.type) {
                              if (numImage >= 3) {
                                widget.controller.nextPage(
                                  duration: Duration(milliseconds: 500),
                                  curve: Curves.easeIn,
                                );
                              }
                            } else {
                              if (widget.id < 5 && numImage >= 1) {
                                widget.controller.nextPage(
                                  duration: Duration(milliseconds: 500),
                                  curve: Curves.easeIn,
                                );
                              } else if (widget.id > 5 && numImage >= 3) {
                                widget.controller.nextPage(
                                  duration: Duration(milliseconds: 500),
                                  curve: Curves.easeIn,
                                );
                              }
                            }
                          },
                          child: Text(
                            'Next',
                            style: TextStyle(
                                fontSize: 16,
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w300),
                          ),
                          style: ButtonStyle(
                              backgroundColor: !widget.type
                                  ? numImage >= 3
                                      ? MaterialStateProperty.all<Color>(
                                          Color(0xff691A47))
                                      : MaterialStateProperty.all<Color>(
                                          Color(0xffCCCCCC))
                                  : widget.id > 5
                                      ? numImage >= 3
                                          ? MaterialStateProperty.all<Color>(
                                              Color(0xff691A47))
                                          : MaterialStateProperty.all<Color>(
                                              Color(0xffCCCCCC))
                                      : numImage >= 1
                                          ? MaterialStateProperty.all<Color>(
                                              Color(0xff691A47))
                                          : MaterialStateProperty.all<Color>(
                                              Color(0xffCCCCCC)),
                              shape: MaterialStateProperty.all<
                                      RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(6.0)))),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: MediaQuery.of(context).size.height * (116 / 844),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
