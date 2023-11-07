import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:mylos_adoption_app/Handlers/Edit_profile_handler.dart';
import 'package:mylos_adoption_app/Pages/OnoardingScreen.dart';
import 'package:mylos_adoption_app/Pages/Screens/editdetails.dart';
import 'package:mylos_adoption_app/Pages/UpdateQuestionaire/UpdateOptions.dart';
import 'package:mylos_adoption_app/app/app_theme/colors.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../app/reusable/global_widget.dart';
import '../../app/routes/app_pages.dart';
import '../../const.dart';
import '../UpdateQuestionaire/UpdateBinary.dart';

class Page4 extends StatefulWidget {
  @override
  State<Page4> createState() => _Page4State();
}

class _Page4State extends State<Page4> {
  EditProfile editProfile = Get.put(EditProfile());

  @override
  Widget build(BuildContext context) {
    return GetBuilder(builder: (EditProfile editProfile) {
      return editProfile.isLoading
          ? Center(
              child: CircularProgressIndicator(
              color: Color(0xff691A47),
            ))
          : SafeArea(
              child: SmartRefresher(
                controller: Constants.editProfile,
                onRefresh: () async {
                  editProfile.getDetails();
                  editProfile.checkIsExisting();
                  Constants.editProfile.refreshCompleted();
                },
                header: refreshIndicator(),
                child: SingleChildScrollView(
                  child: Container(
                      color: Colors.white,
                      child: Column(
                        children: [
                          Container(
                            height: 200,
                            margin: const EdgeInsets.all(20.0),
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.purple),
                            width: MediaQuery.of(context).size.width,
                            child: (editProfile.details[0]['photo'].isNotEmpty
                                    ? true
                                    : false)
                                ? Image.network(
                                    "${editProfile.details[0]['photo'][0]['path'] ?? ""}",
                                    width: MediaQuery.of(context).size.width,
                                    fit: BoxFit.cover,
                                    loadingBuilder:
                                        (context, child, loadingProgress) {
                                      if (loadingProgress == null) return child;
                                      return Center(
                                        child: CircularProgressIndicator(
                                          color: Color(0xff691A47),
                                        ),
                                      );
                                    },
                                  )
                                : Icon(
                                    Icons.person,
                                    size: 150,
                                    color: AppColors.white,
                                  ),
                          ),
                          if (editProfile.details[0]["name"].isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.all(20.0),
                              child: Text(
                                "${editProfile.details[0]["name"]}, ${editProfile.details[0]["age"] ?? ""}",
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
                                    builder: (context) => UserDetails(
                                        editProfile.details, false)),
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
                                top: 40.0, left: 30, right: 30),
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
                                top: 40.0, left: 30, right: 30),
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
                                        fontWeight: FontWeight.w600,
                                        fontSize: 16),
                                  ),
                                  Icon(Icons.arrow_forward_ios)
                                ],
                              ),
                            ),
                          ),
                          editProfile.isExisting
                              ? SizedBox.shrink()
                              : Padding(
                                  padding: const EdgeInsets.only(
                                      top: 50.0, left: 30, right: 30),
                                  child: Row(
                                    children: [
                                      Text(
                                        'Edit preferences',
                                        style: TextStyle(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 16),
                                      ),
                                    ],
                                  ),
                                ),
                          editProfile.isExisting
                              ? SizedBox.shrink()
                              : Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Wrap(
                                    children: [
                                      _preferencesBox(
                                          "Previous pet \nparent?",
                                          UpdateBinary(
                                            refreshController: true,
                                            ispet: false,
                                            isTrueOrFalse: editProfile
                                                        .details[0]["data"] !=
                                                    null
                                                ? editProfile.details[0]["data"]
                                                            ["answer"] ==
                                                        "Yes"
                                                    ? true
                                                    : false
                                                : false,
                                            id: 5,
                                            question:
                                                'Are you a previous pet parent?',
                                          )),
                                      _preferencesBox(
                                          "Mostly indoors or \noutdoors?",
                                          UpdateOptions(
                                              answerId: editProfile.details[0]
                                                          ["data"] !=
                                                      null
                                                  ? editProfile.details[0]
                                                                  ["data"]["8"]
                                                                  ["answer"]
                                                              .toLowerCase() ==
                                                          "Outside"
                                                              .toLowerCase()
                                                      ? 0
                                                      : 1
                                                  : 0,
                                              id: 8,
                                              question:
                                                  'Will your pet be mostly indoors or outdoors during the day?',
                                              options: [
                                                'Outside',
                                                'Indoors',
                                              ])),
                                      _preferencesBox(
                                          "Do you travel \nfrequently?",
                                          UpdateBinary(
                                            isTrueOrFalse: editProfile
                                                        .details[0]["data"] !=
                                                    null
                                                ? editProfile.details[0]["data"]
                                                            ["11"]["answer"] ==
                                                        "Yes"
                                                    ? true
                                                    : false
                                                : false,
                                            ispet: false,
                                            id: 11,
                                            question:
                                                "Do you travel frequently?",
                                          )),
                                      _preferencesBox(
                                          "Do you live in owned \nor rented \naccommodation?",
                                          UpdateOptions(
                                              answerId: editProfile.details[0]
                                                          ["data"] !=
                                                      null
                                                  ? editProfile.details[0]
                                                                  ["data"]["6"]
                                                                  ["answer"]
                                                              .toLowerCase() ==
                                                          "Owned".toLowerCase()
                                                      ? 0
                                                      : editProfile.details[0]
                                                                      ["data"]
                                                                      ["6"]
                                                                      ["answer"]
                                                                  .toLowerCase() ==
                                                              "Other".toLowerCase()
                                                          ? 2
                                                          : 1
                                                  : 0,
                                              id: 6,
                                              question: 'Do you live in owned or rented accommodation?',
                                              options: [
                                                'Owned',
                                                'Rented',
                                                'Other'
                                              ])),
                                      _preferencesBox(
                                        "Is everyone in your family \nhappy with you \nbringing a pet home?",
                                        UpdateBinary(
                                          ispet: false,
                                          id: 7,
                                          isTrueOrFalse: editProfile.details[0]
                                                      ["data"] !=
                                                  null
                                              ? editProfile.details[0]["data"]
                                                          ["7"]["answer"] ==
                                                      "Yes"
                                                  ? true
                                                  : false
                                              : false,
                                          question:
                                              "Is everyone in your family happy with you bringing a pet home?",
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
                                        builder: (context) =>
                                            OnboardingScreen()),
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
                                  Icon(
                                    Icons.power_settings_new_rounded,
                                    color: Color(0xffFF0000),
                                  )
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
              ),
            );
    });
  }

  Widget _preferencesBox(String content, Widget NavigatorScreen) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => NavigatorScreen),
        );
      },
      child: Container(
        height: 70,
        decoration: BoxDecoration(
            border: Border.all(color: Colors.black, width: 0.5),
            borderRadius: BorderRadius.circular(4)),
        padding: const EdgeInsets.all(10),
        margin: const EdgeInsets.all(5),
        child: Text(
          content,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12),
        ),
      ),
    );
  }
}
