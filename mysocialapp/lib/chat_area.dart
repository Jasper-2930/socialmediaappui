import 'package:flutter/material.dart';
import 'message_bubble.dart';
import 'package:mysocialapp/friend_list.dart';
import 'news_feed.dart';


class ChatArea extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // MAIN CHAT
        Expanded(
          child: Container(
            color: Colors.grey[850],
            child: Column(
              children: [

                // TOP BAR
                Container(
                  height: 60,
                  color: Colors.black,
                  alignment: Alignment.centerLeft,
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    "# general",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                  ),
                ),

                // MESSAGE LIST
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.all(15),
                    children: [
                      MessageBubble(text: "Hello!", isMe: true),
                      MessageBubble(text: "Hi there 👋", isMe: false),
                      MessageBubble(text: "This is my social app UI", isMe: true),
                      MessageBubble(text: "Looks clean 🔥", isMe: false),
                    ],
                  ),
                ),

                // INPUT FIELD
                Container(
                  padding: EdgeInsets.all(10),
                  color: Colors.black,
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 15),
                          decoration: BoxDecoration(
                            color: Colors.grey[800],
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: TextField(
                            style: TextStyle(color: Colors.white),
                            decoration: InputDecoration(
                              hintText: "Message...",
                              hintStyle: TextStyle(color: Colors.white54),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        // FRIEND LIST (NEW)
        FriendList(),
      ],
    );
  }
}
