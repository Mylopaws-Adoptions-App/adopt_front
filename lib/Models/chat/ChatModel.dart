class ChatModel {
  String name;
  // String chatname;
  String? icon;
  bool? isGroup;
  String? time;
  String? currentMessage;
  String? status;
  bool select = false;
  int? id;
  String roomId;
  ChatModel({
    required this.name,
    // required this.chatname,
    this.icon,
    this.isGroup,
    this.time,
    this.currentMessage,
    this.status,
    this.select = false,
    this.id,
    required this.roomId,
  });
}
