import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:keyboard_dismisser/keyboard_dismisser.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../const.dart';

class UpdateBinary extends StatefulWidget {
  String question;
  //  List data = [];
  int id;
  int? petid;
  bool ispet;
  UpdateBinary(
      {required this.id,
      required this.question,
      this.petid,
      required this.ispet});
  @override
  State<UpdateBinary> createState() => _UpdateBinaryState();
}

enum Role { yes, no }

class _UpdateBinaryState extends State<UpdateBinary> {
  Role? _title = Role.yes;
  bool is_yes = true;
  bool is_no = false;

  Future<void> sendData(String answer) async {
    SharedPreferences storage = await SharedPreferences.getInstance();
    var token = await storage.getString('token');
    var headers = {'Authorization': 'token $token'};
    var request = http.MultipartRequest(
        'PATCH',
        Uri.parse(widget.ispet
            ? "${Constants.baseUrl}/api/update_question_pet/${widget.petid}/"
            : '${Constants.baseUrl}/api/update_question/'));
    request.fields.addAll({'id': '${widget.id}', 'answer': answer});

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
    return KeyboardDismisser(
      child: Scaffold(
        body: Column(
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
                        Navigator.of(context).pop();
                      },
                      icon: Icon(Icons.arrow_back)),
                ),
                Positioned(
                  top: MediaQuery.of(context).size.height * (165 / 844),
                  left: (45 / 390) * MediaQuery.of(context).size.width,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: (320 / 390) * MediaQuery.of(context).size.width,
                        child: Text(
                          '${widget.question}',
                          style: TextStyle(
                              color: Color(0xff333333),
                              fontSize: 30,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w600),
                        ),
                      ),
                      Text(
                        '*compulsory',
                        style: TextStyle(
                            color: Color(0xffB3B3B3),
                            fontSize: 12,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w400),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 75.0),
                  child: Column(
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.only(
                            top: 350, left: 45, right: 45, bottom: 20),
                        child: ListTile(
                          onTap: () {
                            setState(() {
                              _title = Role.yes;
                              is_yes = true;
                              is_no = false;
                            });
                          },
                          tileColor: is_yes ? Color(0xff691A47) : Colors.white,
                          textColor: is_yes ? Colors.white : Color(0xff333333),
                          shape: RoundedRectangleBorder(
                              side: BorderSide(
                                  width: 2, color: Color(0xff691A47)),
                              borderRadius: BorderRadius.circular(8)),
                          title: const Text(
                            'Yes',
                            style: TextStyle(
                                fontSize: 16,
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w400),
                          ),
                          leading: Radio(
                            activeColor: Colors.white,
                            value: Role.yes,
                            groupValue: _title,
                            onChanged: (Role? value) {},
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 45, right: 45),
                        child: ListTile(
                          onTap: () {
                            setState(() {
                              _title = Role.no;
                              is_yes = false;
                              is_no = true;
                            });
                          },
                          tileColor: is_no ? Color(0xff691A47) : Colors.white,
                          textColor: is_no ? Colors.white : Color(0xff333333),
                          shape: RoundedRectangleBorder(
                              side: BorderSide(
                                  width: 2, color: Color(0xff691A47)),
                              borderRadius: BorderRadius.circular(8)),
                          title: const Text(
                            'No',
                            style: TextStyle(
                                fontSize: 16,
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w400),
                          ),
                          leading: Radio(
                            activeColor: Colors.white,
                            value: Role.no,
                            groupValue: _title,
                            onChanged: (Role? value) {},
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: MediaQuery.of(context).size.height * (678 / 844),
                  left: (65 / 390) * MediaQuery.of(context).size.width,
                  child: SizedBox(
                    height: MediaQuery.of(context).size.height * (50 / 844),
                    width: MediaQuery.of(context).size.width * (260 / 390),
                    child: ElevatedButton(
                      onPressed: () async {
                        // widget.data['${widget.id}'] = is_yes?'Yes':'No';
                        await sendData(is_yes ? 'Yes' : 'No');
                        Navigator.of(context).pop();
                      },
                      child: Text(
                        'Save',
                        style: TextStyle(
                            fontSize: 16,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w300),
                      ),
                      style: ButtonStyle(
                          backgroundColor: MaterialStateProperty.all<Color>(
                              Color(0xff691A47)),
                          shape:
                              MaterialStateProperty.all<RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(6.0)))),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
