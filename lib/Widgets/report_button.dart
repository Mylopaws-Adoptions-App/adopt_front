import 'package:flutter/material.dart';

import '../Pages/Screens/report_screen.dart';

class ReportButton extends StatelessWidget {
  ReportButton({Key? key,  required this.idToBeReported,required this.nameToBeReported})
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
      child: Container(
        height: 50,
        width: MediaQuery.of(context).size.width * 0.5,
        color: Colors.red,
        child: Center(
            child: Text(
          'Report User',
          style: TextStyle(
              color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        )),
      ),
    );
  }
}
