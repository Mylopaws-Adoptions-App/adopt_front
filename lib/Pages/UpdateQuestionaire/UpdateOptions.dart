import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:keyboard_dismisser/keyboard_dismisser.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../app/constants/app_constants.dart';
import '../../const.dart';

class UpdateOptions extends StatefulWidget {
  String question;
  List options;
  int id;
  int answerId;
  bool? refreshController;

  UpdateOptions({
    required this.id,
    required this.question,
    required this.options,
    required this.answerId,
    this.refreshController,
  });

  @override
  State<UpdateOptions> createState() => _UpdateOptionsState();
}

class _UpdateOptionsState extends State<UpdateOptions> {
  var _initialValue;
  List<bool> is_click = [];

  List<bool> setList() {
    List<bool> temp = [];

    for (int i = 0; i < widget.options.length; i++) {
      if (i == widget.answerId) {
        _initialValue = widget.options[widget.answerId];
        temp.add(true);
      } else {
        temp.add(false);
      }
    }
    return temp;
  }

  void setFalse(temp) {
    for (int i = 0; i < widget.options.length; i++) {
      temp[i] = false;
    }
  }

  Future<void> sendData(String answer) async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: 'token');
    var headers = {'Authorization': 'token $token'};
    var request = http.MultipartRequest(
        'PATCH', Uri.parse('${Constants.baseUrl}/api/update_question/'));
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
    is_click = setList();

    super.initState();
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
                        Constants.editProfile.requestRefresh();
                      },
                      icon: SvgPicture.string(SvgString.back)),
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
                  padding: EdgeInsets.only(
                    top: MediaQuery.of(context).size.height * (328 / 700),
                  ),
                  child: SizedBox(
                    height: MediaQuery.of(context).size.height * (300 / 844),
                    child: ListView.separated(
                      physics: widget.options.length < 4
                          ? NeverScrollableScrollPhysics()
                          : null,
                      itemCount: widget.options.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 20),
                      itemBuilder: (context, index) => Padding(
                        padding: const EdgeInsets.only(left: 45.0, right: 45.0),
                        child: InkWell(
                          onTap: () {
                            setState(() {
                              _initialValue = widget.options[index].toString();
                              setFalse(is_click);
                              is_click[index] = true;
                            });
                          },
                          child: Container(
                            height: 59,
                            decoration: BoxDecoration(
                              color: is_click[index]
                                  ? Color(0xff691A47)
                                  : Colors.white,
                              border: Border.all(
                                width: 2,
                                color: Color(0xff691A47),
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                Radio(
                                  activeColor: Colors.white,
                                  value: widget.options[index].toString(),
                                  groupValue: _initialValue.toString(),
                                  onChanged: (value) {},
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left: 10.0),
                                  child: Text(
                                    '${widget.options[index]}',
                                    style: TextStyle(
                                        color: is_click[index]
                                            ? Colors.white
                                            : Color(0xff333333),
                                        fontSize: 16,
                                        fontFamily: 'Inter',
                                        fontWeight: FontWeight.w400),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: MediaQuery.of(context).size.height * (678 / 800),
                  left: (65 / 390) * MediaQuery.of(context).size.width,
                  child: SizedBox(
                    height: MediaQuery.of(context).size.height * (50 / 844),
                    width: MediaQuery.of(context).size.width * (260 / 390),
                    child: ElevatedButton(
                      onPressed: () async {
                        await sendData('$_initialValue');
                        Get.back();
                        Constants.editProfile.requestRefresh();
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
