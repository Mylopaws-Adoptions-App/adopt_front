import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:keyboard_dismisser/keyboard_dismisser.dart';

import '../../const.dart';

class ReportScreen extends StatefulWidget {
  ReportScreen(
      {Key? key, required this.idToBeReported, required this.nameToBeReported})
      : super(key: key);
  String idToBeReported;
  String nameToBeReported;

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  TextEditingController reasonController = TextEditingController();
  bool isChecked = false;
  bool circle = false;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: KeyboardDismisser(
            child: Scaffold(
      appBar: AppBar(
        leading: const BackButton(
          color: Colors.black,
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: SizedBox(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height - 150,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30.0),
                  child: Text('Report ${widget.nameToBeReported}',
                      style:
                          TextStyle(fontWeight: FontWeight.w600, fontSize: 35)),
                ),
              ),
              Column(
                children: [
                  Container(
                    height: 250,
                    width: MediaQuery.of(context).size.width * 0.826,
                    child: TextField(
                        onChanged: (value) {
                          setState(() {
                            isChecked = value.isNotEmpty;
                          });
                        },
                        style: TextStyle(color: Color(0xff000000)),
                        controller: reasonController,
                        keyboardType: TextInputType.text,
                        maxLines: 12,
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
                            hintText: 'Mention reason ...',
                            hintStyle: TextStyle(
                                color: Color(0xff999999), fontSize: 12))),
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                        left: MediaQuery.of(context).size.width * 0.650,
                        top: 5),
                    child: Text('100 words',
                        style:
                            TextStyle(color: Color(0xff999999), fontSize: 12)),
                  ),
                ],
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * (50 / 844),
                width: MediaQuery.of(context).size.width * (260 / 390),
                child: ElevatedButton(
                  onPressed: () async {
                    if (isChecked) {
                      FocusManager.instance.primaryFocus?.unfocus();
                      setState(() {
                        circle = true;
                      });

                      submitReport();
                      //TODO:
                      // login('+91${mobileController.text}', verificationIDRecieved,
                      //     widget.type, context);
                      // verifyNumber('+91${mobileController.text}',
                      //     verificationIDRecieved, widget.type, context);
                    }
                  },
                  child: circle
                      ? CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2.0,
                        )
                      : Text(
                          'Submit',
                          style: TextStyle(
                              fontSize: 16,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w500),
                        ),
                  style: ButtonStyle(
                      backgroundColor: isChecked
                          ? MaterialStateProperty.all<Color>(Color(0xff691A47))
                          : MaterialStateProperty.all<Color>(Color(0xffCCCCCC)),
                      shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                          RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6.0)))),
                ),
              ),
            ],
          ),
        ),
      ),
    )));
  }

  submitReport() async {
    print('hi');
    FlutterSecureStorage storage = FlutterSecureStorage();
    String? token = await storage.read(key: 'token');
    if (token == null) {
      //TODO: handle edge case
    } else {
      print(token);
      print(widget.idToBeReported);
      print(reasonController.text);
      var headers = {'Authorization': 'token ${token}'};
      try {
        http.Response response = await http.post(
            headers: headers,
            Uri.parse(
                '${Constants.baseUrl}/api/report/${widget.idToBeReported}/'),
            body: {'reason': reasonController.text.toString()});

        if (response.statusCode == 200) {
          Navigator.of(context).pop();
          Fluttertoast.showToast(
            msg: 'Reported user ${widget.nameToBeReported}',
            toastLength: Toast.LENGTH_SHORT,
          );
        } else if (response.statusCode == 400) {

          Fluttertoast.showToast(
            msg: "you have already blocked this user",
            toastLength: Toast.LENGTH_SHORT,
          );
          Navigator.of(context).pop();
          print(response.reasonPhrase);
        } else {
          print(response.statusCode);
          Navigator.of(context).pop();
          Fluttertoast.showToast(
            msg: "Error occurred",
            toastLength: Toast.LENGTH_SHORT,
          );
          print(response.reasonPhrase);
        }
      } catch (e) {
        Fluttertoast.showToast(
          msg: " Check connectivity and try again",
          toastLength: Toast.LENGTH_SHORT,
        );
      }
    }
  }
}
