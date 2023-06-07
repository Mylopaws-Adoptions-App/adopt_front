import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:keyboard_dismisser/keyboard_dismisser.dart';
import 'package:mylos_adoption_app/Pages/UpdateQuestionaire/UpdatedDesc.dart';

import '../../const.dart';
import '../UpdateQuestionaire/UpdateBinary.dart';

class PetData {
  String? Question;
  String? answer;
  void Function()? onTap;
  PetData({this.Question, this.answer, this.onTap});
}

class IndiPetDetails extends StatefulWidget {
  List detials;
  int id;
  IndiPetDetails(this.id, this.detials);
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
          title: Center(child: const Text('Mark the pup as adopted ?')),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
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
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: Color(0xff691A47)),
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
    var request = http.MultipartRequest('PATCH', Uri.parse('${Constants.baseUrl}/api/rescuer_adopt/${widget.id}/'));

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
    List<PetData> petList = [
      PetData(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => UpdateBinary(
                        petid: widget.id,
                        ispet: true,
                        id: 10,
                        question: 'Is the pet vaccinated?',
                      )),
            );
          },
          Question: 'Vaccinated?',
          answer: widget.detials[0]['data']['10']['answer']),
      PetData(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => UpdateBinary(
                        ispet: true,
                        petid: widget.id,
                        id: 11,
                        question: "Is the pet dewormed?",
                      )),
            );
          },
          Question: 'Dewormed?',
          answer: widget.detials[0]['data']['11']['answer']),
      PetData(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => UpdateBinary(
                        petid: widget.id,
                        ispet: true,
                        id: 16,
                        question: 'Is the pawchild trained?',
                      )),
            );
          },
          Question: 'Is the pawchild trained?',
          answer: widget.detials[0]['data']['16']['answer']),
      PetData(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => UpdateBinary(
                        ispet: true,
                        petid: widget.id,
                        id: 17,
                        question: "Does the pawchild have separation anxiety from you?",
                      )),
            );
          },
          Question: 'Separation anxiety?',
          answer: widget.detials[0]['data']['17']['answer']),
      PetData(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => UpdatedDescriptive(
                      hint: widget.detials[0]['data']['12']['answer'],
                      id: 12,
                      question: 'Tell us a bit about the history of the pup/kitten',
                      petid: widget.id)),
            );
          },
          Question: 'Tell us a bit about the history of the pup/kitten',
          answer: ""),
      PetData(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => UpdatedDescriptive(
                      hint: widget.detials[0]['data']['13']['answer'],
                      id: 13,
                      question: 'Is the pup/kitten friendly with other animals?',
                      petid: widget.id)),
            );
          },
          Question: 'Is the pup/kitten friendly with other animals?',
          answer: ""),
      PetData(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => UpdatedDescriptive(
                    hint: widget.detials[0]['data']['14']['answer'],
                    id: 14,
                    question: 'What is his/her favourite food?',
                    petid: widget.id)),
          );
        },
        Question: 'What is his/her favourite food?',
        answer: "",
      ),
      PetData(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => UpdatedDescriptive(
                      hint: widget.detials[0]['data']['15']['answer'],
                      id: 15,
                      question: 'Is the pup/kitten child friendly / stranger friendly?',
                      petid: widget.id)),
            );
          },
          Question: 'Is the pup/kitten child friendly / stranger friendly?',
          answer: ""),
      PetData(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => UpdatedDescriptive(
                      hint: widget.detials[0]['data']['18']['answer'],
                      id: 18,
                      question:
                          'If the pup/kitten is outdoors, will he/she be independent or dependent on the pet parent?',
                      petid: widget.id)),
            );
          },
          Question: 'If the pup/kitten is outdoors, will be independ...',
          answer: ""),
      PetData(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => UpdatedDescriptive(
                      hint: widget.detials[0]['data']['19']['answer'],
                      id: 19,
                      question: 'Any other behavioral traits you would like to mention?',
                      petid: widget.id)),
            );
          },
          Question: 'Any other behavioral traits you would like to mention?',
          answer: "")
    ];
    return SafeArea(
      child: KeyboardDismisser(
        child: Scaffold(
            appBar: AppBar(
              leading: const BackButton(
                color: Colors.black,
              ),
              backgroundColor: Colors.white,
              elevation: 0,
              title: Text(
                "Edit Pet",
                style: TextStyle(color: Colors.black, fontFamily: "Inter", fontSize: 20, fontWeight: FontWeight.w500),
              ),
              centerTitle: true,
            ),
            body: SingleChildScrollView(
              child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Text(
                            'Mark Pet as Adopted',
                            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                          ),
                          InkWell(
                            onTap: () {
                              _showMyDialog();
                              print(widget.detials);
                            },
                            child: Padding(
                              padding: const EdgeInsets.only(top: 8.0, left: 150),
                              child: SizedBox(width: 30, child: Image.asset('images/final_paw.png')),
                            ),
                          )
                        ],
                      ),
                      ListView.builder(
                          itemCount: petList.length,
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemBuilder: (context, i) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
                              child: Container(
                                  height: 50,
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(40),
                                    ),
                                    border: Border.all(
                                      width: 1,
                                      color: Colors.grey,
                                      style: BorderStyle.solid,
                                    ),
                                  ),
                                  child: GestureDetector(
                                    onTap: petList[i].onTap,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 10),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              petList[i].Question ?? '',
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                  fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xff691A47)),
                                            ),
                                          ),
                                          SizedBox(
                                            width: 50,
                                            child: Text(
                                              petList[i].answer ?? '',
                                              style: TextStyle(
                                                fontSize: 11,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  )),
                            );
                          })
                    ],
                  )),
            )),
      ),
    );
  }
}
