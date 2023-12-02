import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:mylos_adoption_app/Pages/Screens/editdetails.dart';
import 'package:mylos_adoption_app/Pages/Screens/petdetails.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../app/routes/app_pages.dart';
import '../../const.dart';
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
        'GET', Uri.parse('${Constants.baseUrl}/api/profile/'));

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    if (response.statusCode >= 200 && response.statusCode < 300) {
      print('got profile');
      var jsonResponse = await response.stream.bytesToString();
      var result = jsonDecode(jsonResponse);
      details.add(result);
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
            child: RefreshIndicator(
              onRefresh: () async {
                setState(() {});
              },
              child: Container(
                  color: Colors.white,
                  child: Column(
                    children: [
                      SizedBox(
                        height: 250,
                        width: MediaQuery.of(context).size.width,
                        child: Image.network(
                          details[0]['photo'].length == 0
                              ? "https://img.freepik.com/premium-vector/user-profile-icon-flat-style-member-avatar-vector-illustration-isolated-background-human-permission-sign-business-concept_157943-15752.jpg?w=360"
                              : "${details[0]['photo'][0]['path']}",
                          width: MediaQuery.of(context).size.width,
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return Center(
                              child: CircularProgressIndicator(
                                color: Color(0xff691A47),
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
                                builder: (context) =>
                                    UserDetails(details, true)),
                          );
                        }),
                        child: SizedBox(
                          height: 29,
                          width: 90,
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
                      Padding(
                        padding: const EdgeInsets.only(
                            top: 40.0, left: 30, right: 30),
                        child: InkWell(
                          onTap: () async {
                            var whatsappUrl =
                                "whatsapp://send?phone=+919036608453" +
                                    "&text=${Uri.encodeComponent('Hi, I would like to enquire about Mylopaws services')}";
                            try {
                              launch(whatsappUrl);
                            } catch (e) {
                              //To handle error and display error message
                              print(e);
                              print('error');
                            }
                          },
                          child: Row(
                            mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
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
                            top: 30.0, left: 30, right: 30),
                        child: InkWell(
                          onTap: () async {
                            Get.toNamed(Routes.ABOUTUS);
                          },
                          child: Row(
                            mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'About Us',
                                style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16),
                              ),
                              Icon(Icons.arrow_forward_ios)
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                            top: 30.0, left: 28, right: 28),
                        child: InkWell(
                          onTap: () async {
                            Get.toNamed(Routes.PAST_ORDERS);
                          },
                          child: Row(
                            mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Past Orders',
                                style: TextStyle(
                                    fontWeight: FontWeight.w600, fontSize: 16),
                              ),
                              Padding(
                                  padding: const EdgeInsets.only(left: 197.0),
                                  child: Icon(Icons.arrow_forward_ios))
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                            top: 30.0, left: 28, right: 28),
                        child: InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => PetDetails(details)),
                            );
                          },
                          child: Row(
                            mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Edit Pet Details',
                                style: TextStyle(
                                    fontWeight: FontWeight.w600, fontSize: 16),
                              ),
                              Padding(
                                  padding: const EdgeInsets.only(left: 165.0),
                                  child: Icon(Icons.arrow_forward_ios))
                            ],
                          ),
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
                            mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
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
            ),
          );
  }
}
