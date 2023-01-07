import 'package:flutter/material.dart';

import '../Pages/Screens/report_screen.dart';

class ReportButton extends StatelessWidget {
  ReportButton(
      {Key? key, required this.idToBeReported, required this.nameToBeReported})
      : super(key: key);
  String idToBeReported;
  String nameToBeReported;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => ReportScreen(
                    idToBeReported: idToBeReported,
                    nameToBeReported: nameToBeReported,
                  )),
        );
      },
      child: Center(
          child: Text(
        'Report User',
        style: TextStyle(
            color: Color.fromRGBO(105, 26, 71, 1),
            fontSize: 18,
            decoration: TextDecoration.underline),
      )),
    );
  }
}
