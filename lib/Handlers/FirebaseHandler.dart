import 'package:cloud_firestore/cloud_firestore.dart';

FirebaseFirestore db = FirebaseFirestore.instance;

void cloudDebug(String key, String e) {
  DateTime now = DateTime.now();
  final user = <String, dynamic>{
    key:
        '${e + " Time" + now.hour.toString() + ":" + now.minute.toString() + ":" + now.second.toString()}'
  };
  db.collection("debug").add(user).then((DocumentReference doc) =>
      print('DocumentSnapshot added with ID: ${doc.id}'));
}
