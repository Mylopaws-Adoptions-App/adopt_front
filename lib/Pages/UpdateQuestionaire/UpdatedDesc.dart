import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:keyboard_dismisser/keyboard_dismisser.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../const.dart';

class UpdatedDescriptive extends StatefulWidget {
  String question;
  //  List data = [];
  int id;
  int petid;
  String hint;
  UpdatedDescriptive(
      {required this.id,
      required this.question,
      required this.petid,
      required this.hint});
  @override
  State<UpdatedDescriptive> createState() => _UpdatedDescriptiveState();
}

class _UpdatedDescriptiveState extends State<UpdatedDescriptive> {
  TextEditingController descController = TextEditingController();

  Future<void> sendData(String answer) async {
    SharedPreferences storage = await SharedPreferences.getInstance();
    var token = await storage.getString('token');
    var headers = {'Authorization': 'token $token'};
    var request = http.MultipartRequest(
        'PATCH',
        Uri.parse(
            "${Constants.baseUrl}/api/update_question_pet/${widget.petid}/"));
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
        body: SingleChildScrollView(
          child: Stack(
            children: [
              Container(
                height: MediaQuery.of(context).size.height,
              ),
              // SizedBox(
              //   height: MediaQuery.of(context).size.height,
              //   width: MediaQuery.of(context).size.width,
              // ),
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
                child: SizedBox(
                  width: (320 / 390) * MediaQuery.of(context).size.width,
                  child: Text(
                    '${widget.question}',
                    style: TextStyle(
                        color: Color(0xff333333),
                        fontSize: 32,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              Positioned(
                  top: MediaQuery.of(context).size.height * (433 / 844),
                  left: (45 / 390) * MediaQuery.of(context).size.width,
                  child: Container(
                    width: (300 / 390) * MediaQuery.of(context).size.width,
                    height: (150 / 844) * MediaQuery.of(context).size.height,
                    child: TextField(
                        onChanged: (value) {},
                        style: TextStyle(color: Color(0xff000000)),
                        controller: descController,
                        keyboardType: TextInputType.text,
                        maxLines: 12,
                        maxLength: 100,
                        decoration: InputDecoration(
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                color: Color(0xffCCCCCC),
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                color: Color(0xff691A47),
                              ),
                            ),
                            hintText: widget.hint,
                            hintStyle: TextStyle(
                                color: Color(0xff999999), fontSize: 12))),
                  )),
              Positioned(
                top: MediaQuery.of(context).size.height * (678 / 844),
                left: (65 / 390) * MediaQuery.of(context).size.width,
                child: SizedBox(
                  height: MediaQuery.of(context).size.height * (50 / 844),
                  width: MediaQuery.of(context).size.width * (260 / 390),
                  child: ElevatedButton(
                    onPressed: () async {
                      if (descController.text.toString() != '') {
                        FocusManager.instance.primaryFocus?.unfocus();
                        // widget.data['${widget.id}'] = descController.text;
                        await sendData(descController.text.toString());
                        Navigator.of(context).pop();
                      }
                    },
                    child: Text(
                      'Save',
                      style: TextStyle(
                          fontSize: 16,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w300),
                    ),
                    style: ButtonStyle(
                        backgroundColor:
                            MaterialStateProperty.all<Color>(Color(0xff691A47)),
                        // backgroundColor: MaterialStateProperty.all<Color>(Color(0xff691A47)),
                        shape:
                            MaterialStateProperty.all<RoundedRectangleBorder>(
                                RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(6.0)))),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
