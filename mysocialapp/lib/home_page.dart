import 'package:flutter/material.dart';
import 'server_bar.dart';
import 'channel_list.dart';
import 'chat_area.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          ServerBar(),
          ChannelList(),
          Expanded(child: ChatArea()),
        ],
      ),
    );
  }
}