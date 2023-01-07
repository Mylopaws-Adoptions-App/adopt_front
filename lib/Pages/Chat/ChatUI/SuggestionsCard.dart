import 'package:flutter/material.dart';

class SuggestionsCard extends StatefulWidget {
  SuggestionsCard({Key? key, required this.text, required this.controller})
      : super(key: key);
  String text;
  TextEditingController controller;

  @override
  State<SuggestionsCard> createState() => _SuggestionsCardState();
}

class _SuggestionsCardState extends State<SuggestionsCard> {
  bool pressed = false;

  @override
  Widget build(BuildContext context) {
    return pressed
        ? Container()
        : Padding(
          padding: const EdgeInsets.only(right:10.0),
          child: Container(
              height: 85,
              width: 182,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(
                  Radius.circular(20),
                ),
                border: Border.all(
                  color: Color.fromRGBO(105, 26, 71, 1),
                  width: 1.5,
                ),
              ),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    widget.controller.text =
                        widget.controller.value.text + widget.text;
                  });
                  pressed = true;
                },
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text(
                    widget.text,
                    textAlign: TextAlign.left,
                    style: TextStyle(
                        color: Color.fromRGBO(0, 0, 0, 1),
                        fontFamily: 'Inter',
                        fontSize: 12,
                        letterSpacing: 0,
                        fontWeight: FontWeight.normal,
                        height: 1),
                  ),
                ),
              ),
            ),
        );
  }
}
