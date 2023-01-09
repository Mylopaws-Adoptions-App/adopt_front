import 'package:flutter/material.dart';

import '../../../Models/chat/ChatModel.dart';
import '../IndividualChat.dart';

class CustomCard extends StatelessWidget {
  bool type;

  CustomCard({required this.chatModel, required this.type});

  final ChatModel chatModel;

  // final ChatModel sourchat;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (contex) => IndividualPage(
                      type: type,
                      chatModel: chatModel,
                      // sourchat: sourchat,
                    )));
      },
      child: Column(
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundImage: Image.network('${chatModel.icon}').image,
              radius: 30,
              backgroundColor: Colors.blueGrey,
            ),
            title: Text(
              chatModel.name,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
              ),
            ),
            subtitle: Row(
              children: [
                // Icon(Icons.done_all),
                // SizedBox(
                //   width: 3,
                // ),
                (chatModel.currentMessage != null)
                    ? SizedBox(
                  width: MediaQuery.of(context).size.width*0.72,
                      child: Text(
                          chatModel.currentMessage!,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              fontSize: 13, fontWeight: FontWeight.w400),
                        ),
                    )
                    : Container()
              ],
            ),
            // trailing: Text(chatModel.time!),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 20, left: 80),
            child: Divider(
              thickness: 1,
            ),
          ),
        ],
      ),
    );
  }
}
