import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

import '../UpdateQuestionaire/UpdateBinary.dart';
import '../UpdateQuestionaire/UpdateOptions.dart';

class IndiPetDetails extends StatefulWidget {
  int id;
  IndiPetDetails(this.id);
  @override
  State<IndiPetDetails> createState() => _IndiPetDetailsState();
}

class _IndiPetDetailsState extends State<IndiPetDetails> {
  Future<void> _showMyDialog() async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: Center(child: const Text('Mark the pup as rescued ?')),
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
    print(widget.id);
    var request = http.MultipartRequest('POST',
        Uri.parse('http://35.154.38.236:1337/api/pet/adopt/${widget.id}/'));

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    if (response.statusCode == 200) {
      print(await response.stream.bytesToString());
    } else {
      print(response.reasonPhrase);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          appBar: AppBar(
            leading: const BackButton(
              color: Colors.black,
            ),
            backgroundColor: Colors.white,
            elevation: 0,
            title: Text(
              "Edit Pet",
              style: TextStyle(
                  color: Colors.black,
                  fontFamily: "Inter",
                  fontSize: 20,
                  fontWeight: FontWeight.w500),
            ),
            centerTitle: true,
          ),
          body: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        'Mark Pet as Adopted',
                        style: TextStyle(
                            fontWeight: FontWeight.w600, fontSize: 16),
                      ),
                      InkWell(
                        onTap: () {
                          _showMyDialog();
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(top: 8.0, left: 150),
                          child: SizedBox(
                              width: 30,
                              child: Image.asset('images/final_paw.png')),
                        ),
                      )
                    ],
                  ),
                  Padding(
                    padding:
                        const EdgeInsets.only(top: 30.0, left: 30, right: 30),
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
                                border:
                                    Border.all(color: Colors.black, width: 0.5),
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
                                border:
                                    Border.all(color: Colors.black, width: 0.5),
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
                                border:
                                    Border.all(color: Colors.black, width: 0.5),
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
                ],
              ))),
    );
  }
}
