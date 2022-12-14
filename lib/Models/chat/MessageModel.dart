class MessageModel {
  String type;
  String? message;
  String time;
  String? image;
  bool netwrok;
  MessageModel(
      {this.message,
      required this.type,
      required this.time,
      this.image,
      required this.netwrok});
}
