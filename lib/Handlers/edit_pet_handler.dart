import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../Pages/Screens/individualpet.dart';
import '../Pages/UpdateQuestionaire/UpdateBinary.dart';
import '../Pages/UpdateQuestionaire/UpdatedDesc.dart';
import '../const.dart';

class EditPetController extends GetxController {
  List _details = [];

  List get details => _details;

  set details(List value) {
    _details = value;
    update();
  }

  List _argu = [];

  List get argu => _argu;

  set argu(List value) {
    _argu = value;
    update();
  }

  bool _isLoading = true;

  bool get isLoading => _isLoading;

  set isLoading(bool value) {
    _isLoading = value;
    update();
  }

  List<PetData> _petList = [];

  List<PetData> get petList => _petList;

  set petList(List<PetData> value) {
    _petList = value;
    update();
  }

  @override
  void onInit() {
    argu = Get.arguments;
    update();
    getDetails();
    super.onInit();
  }

  Future<void> getDetails() async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: 'token');
    var headers = {'Authorization': 'token $token'};
    var request = http.MultipartRequest(
        'GET', Uri.parse('${Constants.baseUrl}/api/profile/'));

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    if (response.statusCode >= 200 && response.statusCode < 300) {
      print('got profile ==== > sinit');
      var jsonResponse = await response.stream.bytesToString();
      var result = jsonDecode(jsonResponse);
      details.clear();
      details.add(result["rescued_pets"][argu[1]]);
      update();
      petList.clear();
      petList.add(PetData(
          onTap: () {
            Get.to(() => UpdateBinary(
                  isTrueOrFalse:
                      details[0]['data']['10']['answer'].toLowerCase() ==
                              "Yes".toLowerCase()
                          ? true
                          : false,
                  petid: argu[0],
                  ispet: true,
                  id: 10,
                  question: 'Is the pet vaccinated?',
                ));
          },
          Question: 'Vaccinated?',
          answer: details[0]['data']['10']['answer']));
      petList.add(PetData(
          onTap: () {
            Get.to(() => UpdateBinary(
                  ispet: true,
                  petid: argu[0],
                  id: 11,
                  question: "Is the pet dewormed?",
                  isTrueOrFalse:
                      details[0]['data']['11']['answer'].toLowerCase() ==
                              "Yes".toLowerCase()
                          ? true
                          : false,
                ));
          },
          Question: 'Dewormed?',
          answer: details[0]['data']['11']['answer']));
      petList.add(PetData(
          onTap: () {
            Get.to(
              () => UpdateBinary(
                isTrueOrFalse:
                    details[0]['data']['16']['answer'].toLowerCase() ==
                            "Yes".toLowerCase()
                        ? true
                        : false,
                petid: argu[0],
                ispet: true,
                id: 16,
                question: 'Is the pawchild trained?',
              ),
            );
          },
          Question: 'Is the pawchild trained?',
          answer: details[0]['data']['16']['answer']));
      petList.add(PetData(
          onTap: () {
            Get.to(
              () => UpdateBinary(
                isTrueOrFalse:
                    details[0]['data']['17']['answer'].toLowerCase() ==
                            "Yes".toLowerCase()
                        ? true
                        : false,
                ispet: true,
                petid: argu[0],
                id: 17,
                question: "Does the pawchild have separation anxiety from you?",
              ),
            );
          },
          Question: 'Separation anxiety?',
          answer: details[0]['data']['17']['answer']));
      petList.add(PetData(
          onTap: () {
            Get.to(() => UpdatedDescriptive(
                hint: details[0]['data']['12']['answer'],
                id: 12,
                question: 'Tell us a bit about the history of the pup/kitten',
                petid: argu[0]));
          },
          Question: 'Tell us a bit about the history of the pup/kitten',
          answer: ""));
      petList.add(PetData(
          onTap: () {
            Get.to(() => UpdatedDescriptive(
                hint: details[0]['data']['13']['answer'],
                id: 13,
                question: 'Is the pup/kitten friendly with other animals?',
                petid: argu[0]));
          },
          Question: 'Is the pup/kitten friendly with other animals?',
          answer: ""));
      petList.add(PetData(
        onTap: () {
          Get.to(
            (context) => UpdatedDescriptive(
                hint: details[0]['data']['14']['answer'],
                id: 14,
                question: 'What is his/her favourite food?',
                petid: argu[0]),
          );
        },
        Question: 'What is his/her favourite food?',
        answer: "",
      ));
      petList.add(PetData(
          onTap: () {
            Get.to(
              () => UpdatedDescriptive(
                  hint: details[0]['data']['15']['answer'],
                  id: 15,
                  question:
                      'Is the pup/kitten child friendly / stranger friendly?',
                  petid: argu[0]),
            );
          },
          Question: 'Is the pup/kitten child friendly / stranger friendly?',
          answer: ""));
      petList.add(PetData(
          onTap: () {
            Get.to(
              () => UpdatedDescriptive(
                  hint: details[0]['data']['18']['answer'],
                  id: 18,
                  question:
                      'If the pup/kitten is outdoors, will he/she be independent or dependent on the pet parent?',
                  petid: argu[0]),
            );
          },
          Question: 'If the pup/kitten is outdoors, will be independ...',
          answer: ""));
      petList.add(PetData(
          onTap: () {
            Get.to(
              () => UpdatedDescriptive(
                  hint: details[0]['data']['19'] == null
                      ? ""
                      : details[0]['data']['19']['answer'],
                  id: 19,
                  question:
                      'Any other behavioral traits you would like to mention?',
                  petid: argu[0]),
            );
          },
          Question: 'Any other behavioral traits you would like to mention?',
          answer: ""));
      update();
    } else {
      print(response.reasonPhrase);
    }

    isLoading = false;
    update();
  }

  Future<void> showMyDialog(context) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: Center(child: const Text('Mark the pup as adopted ?')),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          content: SingleChildScrollView(
            child: ListBody(
              children: const <Widget>[
                Center(child: Text('you can not undo this action')),
              ],
            ),
          ),
          actions: <Widget>[
            Center(
              child: Container(
                height: 60,
                width: 200,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Color(0xff691A47)),
                child: TextButton(
                  child: const Text(
                    'Yes',
                    style: TextStyle(color: Colors.white),
                  ),
                  onPressed: () {
                    adoptPet();
                    Navigator.of(context).pop();
                  },
                ),
              ),
            ),
            Center(
              child: Container(
                width: 200,
                height: 80,
                child: TextButton(
                  child: const Text(
                    'No',
                    style: TextStyle(color: Color(0xff691A47)),
                  ),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void adoptPet() async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: 'token');
    var headers = {'Authorization': 'token $token'};
    print(argu[0]);
    var request = http.MultipartRequest('PATCH',
        Uri.parse('${Constants.baseUrl}/api/rescuer_adopt/${argu[0]}/'));

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    if (response.statusCode == 200) {
      print(await response.stream.bytesToString());
    } else {
      print(response.reasonPhrase);
    }
  }
}
