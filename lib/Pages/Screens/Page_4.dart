import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:mylos_adoption_app/Pages/OnoardingScreen.dart';
import 'package:mylos_adoption_app/Pages/Questionare/Binary.dart';
import 'package:mylos_adoption_app/Pages/Screens/editdetails.dart';
import 'package:mylos_adoption_app/Pages/Screens/petdetails.dart';
import 'package:http/http.dart' as http;
import 'package:mylos_adoption_app/Pages/UpdateQuestionaire/UpdateOptions.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../const.dart';
import '../UpdateQuestionaire/UpdateBinary.dart';

class Page4 extends StatefulWidget {
  @override
  State<Page4> createState() => _Page4State();
}

class _Page4State extends State<Page4> {
  bool isLoading = true;
  bool first = true;
  bool value = false;
  List details = [];
  Future<void> getDetails() async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: 'token');
    var headers = {'Authorization': 'token $token'};
    var request = http.MultipartRequest(
        'GET', Uri.parse('${Constants.baseUrl}/api/profile/'));

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    if (response.statusCode >= 200 && response.statusCode < 300) {
      print('got profile');
      var jsonResponse = await response.stream.bytesToString();
      var result = jsonDecode(jsonResponse);
      details.add(result);
      print(details);
    } else {
      print(response.reasonPhrase);
    }
    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 0), () async {
      if (first) {
        await getDetails();
        first = false;
      }
    });
    return isLoading
        ? Center(
            child: CircularProgressIndicator(
            color: Color(0xff691A47),
          ))
        : SafeArea(
            child: SingleChildScrollView(
              child: Container(
                  color: Colors.white,
                  child: Column(
                    children: [
                      SizedBox(
                        height: 260,
                        width: MediaQuery.of(context).size.width,
                        child: Image.network(
                          "${details[0]['photo'][0]['path']}",
                          width: MediaQuery.of(context).size.width,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return Center(
                              child: CircularProgressIndicator(
                                value: loadingProgress.expectedTotalBytes !=
                                        null
                                    ? loadingProgress.cumulativeBytesLoaded /
                                        loadingProgress.expectedTotalBytes!
                                    : null,
                              ),
                            );
                          },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Text(
                          "${details[0]["name"]}, ${details[0]["age"]}",
                          style: TextStyle(
                              fontFamily: "Inter",
                              fontWeight: FontWeight.w500,
                              fontSize: 20),
                        ),
                      ),
                      InkWell(
                        onTap: (() {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => UserDetails(details)),
                          );
                        }),
                        child: SizedBox(
                          height: 29,
                          width: 85,
                          child: Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                                color: Color(0xff691A47)),
                            child: Center(
                                child: Text(
                              "Edit Details",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400),
                            )),
                          ),
                        ),
                      ),
                      // Padding(
                      //   padding: const EdgeInsets.only(
                      //       top: 35.0, left: 30, right: 30),
                      //   child: Row(
                      //     children: [
                      //       Text(
                      //         'Hide Profile',
                      //         style: TextStyle(
                      //             fontWeight: FontWeight.w600, fontSize: 16),
                      //       ),
                      //       Padding(
                      //         padding: const EdgeInsets.only(left: 165.0),
                      //         child: Switch(
                      //             value: value,
                      //             onChanged: ((val) {
                      //               setState(() {
                      //                 value = val;
                      //               });
                      //             })),
                      //       )
                      //     ],
                      //   ),
                      // ),
                      Padding(
                        padding: const EdgeInsets.only(
                            top: 40.0, left: 30, right: 30),
                        child: InkWell(
                          onTap: () async {
                            var whatsappUrl =
                                "whatsapp://send?phone=+919036608453" +
                                    "&text=${Uri.encodeComponent('Hi, I would like to enquire about Mylopaw services')}";
                            try {
                              launch(whatsappUrl);
                            } catch (e) {
                              //To handle error and display error message
                              print(e);
                              print('error');
                            }
                          },
                          child: Row(
                            children: [
                              Text(
                                'Contact Us',
                                style: TextStyle(
                                    fontWeight: FontWeight.w600, fontSize: 16),
                              ),
                              Padding(
                                  padding: const EdgeInsets.only(left: 195.0),
                                  child: Icon(Icons.arrow_forward_ios))
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                            top: 50.0, left: 30, right: 30),
                        child: Row(
                          children: [
                            Text(
                              'Edit prefrences',
                              style: TextStyle(
                                  fontWeight: FontWeight.w600, fontSize: 16),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                            top: 30.0, left: 30, right: 30),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => UpdateBinary(
                                            ispet: false,
                                            id: 11,
                                            question:
                                                'Are you okay with a 10-12 year commitment which comes with having a pet in your life?',
                                          )),
                                );
                              },
                              child: Container(
                                height: 35,
                                width: 110,
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        color: Colors.black, width: 0.5),
                                    borderRadius: BorderRadius.circular(4)),
                                child: Center(
                                    child: Padding(
                                  padding: const EdgeInsets.only(left: 8.0),
                                  child: Text(
                                    "okay with long commitment?",
                                    style: TextStyle(fontSize: 14),
                                  ),
                                )),
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => UpdateOptions(
                                              id: 15,
                                              question: 'Where is dog?',
                                              options: [
                                                'tied outside',
                                                'tied indoors',
                                                'loose inside',
                                                'loose outside'
                                              ])),
                                );
                              },
                              child: Container(
                                height: 25,
                                width: 90,
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        color: Colors.black, width: 0.5),
                                    borderRadius: BorderRadius.circular(4)),
                                child: Center(
                                    child: Text(
                                  "Where is Dog?",
                                  style: TextStyle(fontSize: 14),
                                )),
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => UpdateBinary(
                                            ispet: false,
                                            id: 13,
                                            question: "Commitment?",
                                          )),
                                );
                              },
                              child: Container(
                                height: 25,
                                width: 90,
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        color: Colors.black, width: 0.5),
                                    borderRadius: BorderRadius.circular(4)),
                                child: Center(
                                    child: Text(
                                  "Commitment?",
                                  style: TextStyle(fontSize: 14),
                                )),
                              ),
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                            top: 10.0, left: 30, right: 30),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => UpdateBinary(
                                            ispet: false,
                                            id: 6,
                                            question:
                                                "Does anyone in home have pet allergies?",
                                          )),
                                );
                              },
                              child: Container(
                                height: 60,
                                width: 119,
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        color: Colors.black, width: 0.5),
                                    borderRadius: BorderRadius.circular(4)),
                                child: Center(
                                    child: Padding(
                                  padding: const EdgeInsets.only(left: 10.0),
                                  child: Text(
                                    "Does anyone in home have pet allergies?",
                                    style: TextStyle(fontSize: 14),
                                  ),
                                )),
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => UpdateBinary(
                                            ispet: false,
                                            id: 12,
                                            question:
                                                "If you are not at home, is pet tied?",
                                          )),
                                );
                              },
                              child: Container(
                                height: 60,
                                width: 119,
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        color: Colors.black, width: 0.5),
                                    borderRadius: BorderRadius.circular(4)),
                                child: Center(
                                    child: Padding(
                                  padding: const EdgeInsets.only(left: 10.0),
                                  child: Text(
                                    "If you are not at home, is pet tied?",
                                    style: TextStyle(fontSize: 14),
                                  ),
                                )),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                            top: 30.0, left: 30, right: 30),
                        child: InkWell(
                          onTap: (() async {
                            final storage = new FlutterSecureStorage();
                            await storage.deleteAll();
                            Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => OnboardingScreen()),
                                (route) => false);
                          }),
                          child: Row(
                            children: [
                              Text(
                                'Logout',
                                style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                    color: Color(0xffFF0000)),
                              ),
                              Padding(
                                  padding: const EdgeInsets.only(left: 215.0),
                                  child: Icon(
                                    Icons.power_settings_new_rounded,
                                    color: Color(0xffFF0000),
                                  ))
                            ],
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 70,
                      )
                    ],
                  )),
            ),
          );
  }
}
