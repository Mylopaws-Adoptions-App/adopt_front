import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_svg/svg.dart';
import 'package:http/http.dart' as http;
import 'package:keyboard_dismisser/keyboard_dismisser.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../app/constants/app_constants.dart';
import '../../const.dart';

class UpdateBinary extends StatefulWidget {
  String question;

  //  List data = [];
  int id;
  int? petid;
  bool ispet;
  bool? isTrueOrFalse;
  bool? refreshController;

  UpdateBinary(
      {required this.id,
      required this.question,
      this.petid,
      this.refreshController,
      required this.ispet,
      this.isTrueOrFalse});

  @override
  State<UpdateBinary> createState() => _UpdateBinaryState();
}

enum Role { yes, no }

class _UpdateBinaryState extends State<UpdateBinary> {
  Role? _title = Role.yes;
  bool is_yes = true;
  bool is_no = false;

  Future<void> sendData(String answer) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: 'token');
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
  void initState() {
    if (widget.isTrueOrFalse != null) {
      if (widget.isTrueOrFalse ?? false) {
        is_yes = true;
        is_no = false;
        _title = Role.yes;
        setState(() {});
      } else {
        is_yes = false;
        is_no = true;
        _title = Role.no;
        setState(() {});
      }
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var totalH = MediaQuery.of(context).size.height;
    var totalW = MediaQuery.of(context).size.width;
    return KeyboardDismisser(
      child: Scaffold(
        body: Container(
          height: totalH,
          width: totalW,
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: totalH / 10,
                  ),
                  IconButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        if ((widget.refreshController  ?? false) == false) {
                          Constants.refreshController.requestRefresh();
                        } else {
                          Constants.editProfile.requestRefresh();
                        }
                      },
                      icon: SvgPicture.string(SvgString.back)),
                  Container(
                    width: MediaQuery.of(context).size.width,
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
                  SizedBox(
                    height: totalH / 7,
                  ),
                  InkWell(
                    onTap: () {
                      setState(() {
                        _title = Role.yes;
                        is_yes = true;
                        is_no = false;
                      });
                    },
                    child: ListTile(
                      tileColor: is_yes ? Color(0xff691A47) : Colors.white,
                      textColor: is_yes ? Colors.white : Color(0xff333333),
                      shape: RoundedRectangleBorder(
                          side: BorderSide(width: 2, color: Color(0xff691A47)),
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
                  SizedBox(
                    height: totalH / 30,
                  ),
                  InkWell(
                    onTap: () {
                      setState(() {
                        _title = Role.no;
                        is_yes = false;
                        is_no = true;
                      });
                    },
                    child: ListTile(
                      tileColor: is_no ? Color(0xff691A47) : Colors.white,
                      textColor: is_no ? Colors.white : Color(0xff333333),
                      shape: RoundedRectangleBorder(
                          side: BorderSide(width: 2, color: Color(0xff691A47)),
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
                  SizedBox(
                    height: totalH / 6,
                  ),
                  Center(
                    child: SizedBox(
                      height: MediaQuery.of(context).size.height * (50 / 844),
                      width: MediaQuery.of(context).size.width * (260 / 390),
                      child: ElevatedButton(
                        onPressed: () async {
                          // widget.data['${widget.id}'] = is_yes?'Yes':'No';
                          await sendData(is_yes ? 'Yes' : 'No');
                          Navigator.of(context).pop();
                          if ((widget.refreshController  ?? false) == false) {
                            Constants.refreshController.requestRefresh();
                          } else {
                            Future.delayed(Duration.zero, () {
                              Constants.editProfile.requestRefresh();
                            });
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
                            backgroundColor: MaterialStateProperty.all<Color>(
                                Color(0xff691A47)),
                            shape: MaterialStateProperty.all<
                                    RoundedRectangleBorder>(
                                RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(6.0)))),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
