import 'package:flutter/material.dart';

class FriendList extends StatefulWidget {
  @override
  _FriendListState createState() => _FriendListState();
}

class _FriendListState extends State<FriendList> {



  // EDIT THIS SECTION
  List<Map<String, String>> friends = [
    {
      "name": "Rea",
      "avatar": "https://image2url.com/r2/default/images/1771907945786-6e60b988-fe19-4dfa-87c2-b98e3d2d331e.jpg"
    },
    {
      "name": "John Carlo",
      "avatar": "https://image2url.com/r2/default/images/1771907988029-8e8aac06-72fe-4a64-8b23-83833a648122.jpg"
    },
    {
      "name": "Jairo",
      "avatar": "https://image2url.com/r2/default/images/1771908009184-18fd67c8-850a-4d50-b696-fee526db095f.jpg"
    },
    {
      "name": "Jhane",
      "avatar": "https://image2url.com/r2/default/images/1771908034841-4bd4a79b-af7d-4286-94cb-d5a37a2f3be4.jpg"
    },
    {
      "name": "Andy G",
      "avatar": "https://image2url.com/r2/default/images/1771908052605-35e68fb5-ab0d-4bc3-8373-054d54203984.jpg"
    },
  ];

  void openProfile(String name, String avatar) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.grey[900],
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Container(
          padding: EdgeInsets.all(20),
          height: 320,
          child: Column(
            children: [
              CircleAvatar(
                radius: 50,
                backgroundImage: NetworkImage(avatar),
              ),

              SizedBox(height: 15),

              Text(
                name,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 5),

              Text(
                "Online",
                style: TextStyle(color: Colors.green),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      color: Colors.grey[900],
      child: Column(
        children: [

          Container(
            height: 60,
            alignment: Alignment.center,
            child: Text(
              "Friends",
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: friends.length,
              itemBuilder: (context, index) {
                return ListTile(
                  onTap: () => openProfile(
                    friends[index]["name"]!,
                    friends[index]["avatar"]!,
                  ),
                  leading: CircleAvatar(
                    backgroundImage:
                    NetworkImage(friends[index]["avatar"]!),
                  ),
                  title: Text(
                    friends[index]["name"]!,
                    style: TextStyle(color: Colors.white),
                  ),
                  subtitle: Text(
                    "Online",
                    style: TextStyle(color: Colors.green, fontSize: 12),

                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}