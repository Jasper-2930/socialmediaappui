import 'package:flutter/material.dart';

class ServerBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70,
      color: Colors.black,
      child: Column(
        children: [
          SizedBox(height: 40),
          CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(Icons.home, color: Colors.black),
          ),
          SizedBox(height: 20),
          CircleAvatar(
            backgroundColor: Colors.grey[800],
            child: Text("A", style: TextStyle(color: Colors.white)),
          ),
          SizedBox(height: 20),
          CircleAvatar(
            backgroundColor: Colors.grey[800],
            child: Text("B", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
