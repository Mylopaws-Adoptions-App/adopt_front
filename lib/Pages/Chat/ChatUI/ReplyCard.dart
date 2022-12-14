import 'package:flutter/material.dart';

class ReplyCard extends StatelessWidget {
  const ReplyCard({this.message, required this.time, this.image});
  final String? message;
  final String time;
  final String? image;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width - 45,
        ),
        child: Card(
          elevation: 1,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          color: Color(0xffF2F2F2),
          margin: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  left: 20,
                  right: 16,
                  top: 12,
                  bottom: 20,
                ),
                child: message != null
                    ? Text(
                        message!,
                        style: TextStyle(
                            fontSize: 14,
                            color: Colors.black,
                            fontWeight: FontWeight.w400),
                      )
                    : Image.network(image!),
              ),
              Positioned(
                bottom: 6,
                right: 16,
                child: Text(
                  time,
                  style: TextStyle(
                      fontSize: 10,
                      color: Color(0xff999999),
                      fontWeight: FontWeight.w400),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
