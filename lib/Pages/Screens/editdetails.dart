import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:keyboard_dismisser/keyboard_dismisser.dart';
import 'package:mylos_adoption_app/Pages/MainScreen/MainScreen.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

import '../../const.dart';

class UserDetails extends StatefulWidget {
  bool type;
  List details;

  UserDetails(this.details, this.type);

  @override
  State<UserDetails> createState() => _UserDetailsState();
}

class _UserDetailsState extends State<UserDetails> {
  final ImagePicker _picker = ImagePicker();
  TextEditingController nameController = TextEditingController();
  TextEditingController ageController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController descController = TextEditingController();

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
  List imagesData2 = [];
  FlutterSecureStorage _secu = FlutterSecureStorage();
  bool isExisting = false;

  Future<void> saveInfo() async {
    FlutterSecureStorage _secu = FlutterSecureStorage();
    var token = await _secu.read(key: 'token');
    print('token');
    print(token);
    var headers = {'Authorization': 'token $token'};
    String reqType = 'PATCH';
    String url = '${Constants.baseUrl}/api/profile/';
    print(reqType);
    print(url);
    var request = http.MultipartRequest(reqType, Uri.parse(url));

    print('here4');
    request.fields.addAll({
      'name': (nameController.text.toString() == '')
          ? '${widget.details[0]["name"]}'
          : nameController.text.toString(),
      'age': (ageController.text.toString() == '')
          ? '${widget.details[0]["age"]}'
          : ageController.text.toString(),
      'email': (emailController.text.toString() == '')
          ? '${widget.details[0]["email"]}'
          : emailController.text.toString(),
      if (widget.details[0]["job"] == "Owner")
        'bio': descController.text.toString() == ''
            ? '${widget.details[0]["bio"]}'
            : descController.text.toString(),
    });
    print('here2');
    if (widget.details[0]["job"] == "Owner") {
      if (imagesData2.length > 2) {
        for (var i = 0; i < imagesData2.length; i++) {
          print('here3');
          request.files
              .add(await http.MultipartFile.fromPath('photo', imagesData2[i]));
        }
      }
    } else {
      for (var i = 0; i < imagesData2.length; i++) {
        print('here3');
        request.files
            .add(await http.MultipartFile.fromPath('photo', imagesData2[i]));
      }
    }

    request.headers.addAll(headers);
    print('hello2');
    http.StreamedResponse response = await request.send();
    print('req sent');
    if (response.statusCode >= 200 && response.statusCode < 300) {
      print(await response.stream.bytesToString());
      print('success of 2');
    } else {
      print('failed of 2');
      print(response.reasonPhrase);
      print(response.request);
    }
  }

  @override
  initState() {
    super.initState();
    checkIsExisting();
  }

  checkIsExisting() async {
    String? typeString = await _secu.read(key: 'isExisting');

    if (typeString == "true") {
      isExisting = true;
      setState(() {});
    } else {
      isExisting = false;
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: KeyboardDismisser(
        child: Scaffold(
            appBar: AppBar(
              leading: const BackButton(
                color: Colors.black,
              ),
              actions: [
                InkWell(
                  onTap: (() async {
                    await saveInfo();
                    Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                            builder: (context) => TestScreen(
                                type: widget.type,
                                pageIndex: isExisting ? 1 : 3)),
                        (route) => false);
                  }),
                  child: SizedBox(
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Container(
                        height: 25,
                        width: 70,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            color: Color(0xff691A47)),
                        child: Center(
                            child: Text(
                          "Save",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w500),
                        )),
                      ),
                    ),
                  ),
                ),
              ],
              backgroundColor: Colors.white,
              elevation: 0,
              title: Text(
                "Edit Details",
                style: TextStyle(
                    color: Colors.black,
                    fontFamily: "Inter",
                    fontSize: 20,
                    fontWeight: FontWeight.w500),
              ),
              centerTitle: true,
            ),
            body: SingleChildScrollView(
              child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      SizedBox(
                        height: 30,
                      ),
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 20.0),
                            child: Container(
                              width: MediaQuery.of(context).size.width * 0.6,
                              child: TextField(
                                onChanged: (value) {
                                  null;
                                },
                                style: TextStyle(color: Color(0xff000000)),
                                controller: nameController,
                                keyboardType: TextInputType.text,
                                decoration: InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide(
                                        color: Color(0xffCCCCCC),
                                        width: 2.0,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide(
                                        color: Color(0xff691A47),
                                        width: 2.0,
                                      ),
                                    ),
                                    hintText: "${widget.details[0]["name"]}"),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 8.0),
                            child: Container(
                              width: MediaQuery.of(context).size.width * 0.2,
                              child: TextField(
                                onChanged: (value) {
                                  null;
                                },
                                style: TextStyle(color: Color(0xff000000)),
                                controller: ageController,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide(
                                        color: Color(0xffCCCCCC),
                                        width: 2.0,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide(
                                        color: Color(0xff691A47),
                                        width: 2.0,
                                      ),
                                    ),
                                    hintText: "${widget.details[0]["age"]}"),
                              ),
                            ),
                          )
                        ],
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 20.0),
                            child: Container(
                              width: MediaQuery.of(context).size.width * 0.826,
                              child: TextFormField(
                                autovalidateMode:
                                    AutovalidateMode.onUserInteraction,
                                validator: (value) {
                                  RegExp regex = RegExp(
                                      r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$');
                                  if (!regex.hasMatch(value!)) {
                                    return "Enter valid Email";
                                  }
                                  return null;
                                },
                                onChanged: (value) {
                                  null;
                                },
                                style: TextStyle(color: Color(0xff000000)),
                                controller: emailController,
                                keyboardType: TextInputType.text,
                                decoration: InputDecoration(
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide(
                                        color: Color(0xffCCCCCC),
                                        width: 2.0,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide(
                                        color: Color(0xff691A47),
                                        width: 2.0,
                                      ),
                                    ),
                                    hintText: "${widget.details[0]["email"]}"),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(15.0),
                            child: Text(
                              'Images',
                              style: TextStyle(
                                  fontSize: 20, fontWeight: FontWeight.w600),
                            ),
                          )
                        ],
                      ),
                      Row(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(
                              top: MediaQuery.of(context).size.height *
                                  (8 / 844),
                              left: (95 / 390) *
                                  MediaQuery.of(context).size.width,
                            ),
                            child: GestureDetector(
                              onTap: () async {
                                final XFile? photo = await _picker.pickImage(
                                    source: ImageSource.gallery,
                                    imageQuality: 20);
                                image = photo!.path;
                                final String path =
                                    (await getApplicationDocumentsDirectory())
                                        .path;
                                final fileName = (image.split('/').last);
                                await photo.saveTo('$path/$fileName');
                                setState(() {
                                  isC1 = true;
                                  image1 = '$image';
                                  // widget.data.add(image1);
                                  imagesData2.add('$path/$fileName');
                                });
                              },
                              child: Container(
                                height: MediaQuery.of(context).size.height *
                                    (200 / 844),
                                width: MediaQuery.of(context).size.width *
                                    (200 / 390),
                                decoration: BoxDecoration(
                                  color: Color(0xffE6E6E6),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Center(
                                  child: isC1
                                      ? Image.file(File('$image1'))
                                      : Image(
                                          image: Image.network(widget
                                                          .details[0]['photo']
                                                          .length !=
                                                      0
                                                  ? widget.details[0]['photo']
                                                      [0]['path']
                                                  : "https://images.unsplash.com/photo-1438761681033-6461ffad8d80?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8OHx8cHJvZmlsZSUyMHBpY3R1cmV8ZW58MHx8MHx8fDA%3D&auto=format&fit=crop&w=500&q=60")
                                              .image,
                                          width: (200 / 390) *
                                              MediaQuery.of(context).size.width,
                                          fit: BoxFit.cover,
                                        ),
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                      widget.details[0]["job"] == "Owner"
                          ? Row(
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(
                                    top: MediaQuery.of(context).size.height *
                                        (12 / 844),
                                    left: (25 / 390) *
                                        MediaQuery.of(context).size.width,
                                  ),
                                  child: GestureDetector(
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
                                        imagesData2.add('$path/$fileName');
                                      });
                                    },
                                    child: Container(
                                      height:
                                          MediaQuery.of(context).size.height *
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
                                                image: Image.network(widget
                                                            .details[0]['photo']
                                                        [1]['path'])
                                                    .image,
                                                width: (100 / 390) *
                                                    MediaQuery.of(context)
                                                        .size
                                                        .width,
                                              ),
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(
                                    top: MediaQuery.of(context).size.height *
                                        (12 / 844),
                                    left: (15 / 390) *
                                        MediaQuery.of(context).size.width,
                                  ),
                                  child: GestureDetector(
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
                                        imagesData2.add('$path/$fileName');
                                      });
                                    },
                                    child: Container(
                                      height:
                                          MediaQuery.of(context).size.height *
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
                                                image: Image.network(widget
                                                            .details[0]['photo']
                                                        [2]['path'])
                                                    .image,
                                                width: (100 / 390) *
                                                    MediaQuery.of(context)
                                                        .size
                                                        .width,
                                              ),
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(
                                    top: MediaQuery.of(context).size.height *
                                        (12 / 844),
                                    left: (15 / 390) *
                                        MediaQuery.of(context).size.width,
                                  ),
                                  child: GestureDetector(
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
                                        imagesData2.add('$path/$fileName');
                                      });
                                    },
                                    child: Container(
                                      height:
                                          MediaQuery.of(context).size.height *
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
                                                image: widget
                                                            .details[0]['photo']
                                                            .length >
                                                        3
                                                    ? Image.network(
                                                            widget.details[0]
                                                                    ['photo'][3]
                                                                ['path'])
                                                        .image
                                                    : AssetImage(
                                                        "images/image_page.png"),
                                                width: widget
                                                            .details[0]['photo']
                                                            .length >
                                                        3
                                                    ? (100 / 390) *
                                                        MediaQuery.of(context)
                                                            .size
                                                            .width
                                                    : (12.5 / 390) *
                                                        MediaQuery.of(context)
                                                            .size
                                                            .width,
                                              ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            )
                          : Container(),
                      SizedBox(
                        height: 20,
                      ),
                      widget.details[0]["job"] == "Owner"
                          ? Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(15.0),
                                  child: Text(
                                    'Bio',
                                    style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w600),
                                  ),
                                )
                              ],
                            )
                          : Container(),
                      widget.details[0]["job"] == "Owner"
                          ? Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(20.0),
                                  child: Container(
                                    height: 150,
                                    width: MediaQuery.of(context).size.width *
                                        0.826,
                                    child: TextField(
                                        onChanged: (value) {
                                          null;
                                        },
                                        style:
                                            TextStyle(color: Color(0xff000000)),
                                        controller: descController,
                                        keyboardType: TextInputType.text,
                                        maxLines: 12,
                                        decoration: InputDecoration(
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              borderSide: BorderSide(
                                                color: Color(0xffCCCCCC),
                                              ),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              borderSide: BorderSide(
                                                color: Color(0xff691A47),
                                              ),
                                            ),
                                            hintText:
                                                'Anything you would like to write ...',
                                            hintStyle: TextStyle(
                                                color: Color(0xff999999),
                                                fontSize: 12))),
                                  ),
                                ),
                              ],
                            )
                          : Container()
                    ],
                  )),
            )),
      ),
    );
  }
}
