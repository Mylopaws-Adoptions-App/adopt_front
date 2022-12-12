import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:mylos_adoption_app/Pages/Screens/editdetails.dart';
import 'package:mylos_adoption_app/Pages/Screens/petdetails.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher_string.dart';
import 'package:whatsapp_unilink/whatsapp_unilink.dart';
import 'package:url_launcher/url_launcher.dart';
import '../OnoardingScreen.dart';

class Page4Adopter extends StatefulWidget {
  @override
  State<Page4Adopter> createState() => _Page4AdopterState();
}

class _Page4AdopterState extends State<Page4Adopter> {
  bool isLoading = true;
  bool first = true;
  bool value = false;
  List details = [];
  Future<void> getDetails() async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: 'token');
    var headers = {'Authorization': 'token $token'};
    var request = http.MultipartRequest(
        'GET', Uri.parse('http://35.154.38.236:1337/api/profile/'));

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    if (response.statusCode >= 200 && response.statusCode < 300) {
      print('got profile');
      var jsonResponse = await response.stream.bytesToString();
      var result = jsonDecode(jsonResponse);
      details.add(result);
      print(details[0]['rescued_pets'][0]);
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
                    //   padding:
                    //       const EdgeInsets.only(top: 50.0, left: 30, right: 30),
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
                      padding:
                          const EdgeInsets.only(top: 20.0, left: 30, right: 30),
                      child: InkWell(
                        onTap: () async {
                          print('contact us');
                          // final link = WhatsAppUnilink(
                          //   phoneNumber: '+91-90366 08453',
                          //   text: "Testing",
                          // );
                          // String link2 = link.toString();
                          // // Convert the WhatsAppUnilink instance to a string.
                          // // Use either Dart's string interpolation or the toString() method.
                          // // The "launchUrlString" method is part of "url_launcher_string".
                          // await launchUrlString(link2);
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
                      padding:
                          const EdgeInsets.only(top: 30.0, left: 30, right: 30),
                      child: Row(
                        children: [
                          Text(
                            'Edit Pet Details',
                            style: TextStyle(
                                fontWeight: FontWeight.w600, fontSize: 16),
                          ),
                          Padding(
                              padding: const EdgeInsets.only(left: 165.0),
                              child: InkWell(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              PetDetails(details)),
                                    );
                                  },
                                  child: Icon(Icons.arrow_forward_ios)))
                        ],
                      ),
                    ),
                    Padding(
                      padding:
                          const EdgeInsets.only(top: 60.0, left: 30, right: 30),
                      child: InkWell(
                        onTap: (() async {
                          final storage = new FlutterSecureStorage();
                          await storage.deleteAll();
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                                builder: (context) => OnboardingScreen()),
                          );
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
                    )
                  ],
                )),
          );
  }
}
