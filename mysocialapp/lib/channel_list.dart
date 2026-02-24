import 'package:flutter/material.dart';

class ChannelList extends StatelessWidget {
  final String avatarUrl =
      "https://m.media-amazon.com/images/S/pv-target-images/48448d3f65992c3c9da909933f7fa659efe20d88becd4b62459bc62e0da1889a.jpg"; // change this to your image URL

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 170,
      color: Colors.grey[900],
      child: Column(
        children: [

          // CHANNELS
          Expanded(
            child: ListView(
              children: [
                ListTile(
                  title: Text("general",
                      style: TextStyle(color: Colors.white)),
                ),
                ListTile(
                  title: Text("chat",
                      style: TextStyle(color: Colors.white)),
                ),
                ListTile(
                  title: Text("media",
                      style: TextStyle(color: Colors.white)),
                ),
                ListTile(
                  title: Text("announcements",
                      style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          ),

          // PROFILE SECTION
          Container(
            padding: EdgeInsets.all(12),
            color: Colors.black,
            child: GestureDetector(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) =>
                      ProfileDialog(avatarUrl: avatarUrl),
                );
              },
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundImage: NetworkImage(avatarUrl),
                  ),
                  SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("YourName",
                          style: TextStyle(color: Colors.white)),
                      Text("Online",
                          style: TextStyle(
                              color: Colors.green, fontSize: 12)),
                    ],
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileDialog extends StatelessWidget {
  final String avatarUrl;

  const ProfileDialog({required this.avatarUrl});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.grey[900],
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20)),
      child: Container(
        height: 450,
        padding: EdgeInsets.all(20),
        child: SingleChildScrollView(   // 🔥 SCROLLVIEW ADDED
          child: Column(
            children: [

              CircleAvatar(
                radius: 50,
                backgroundImage: NetworkImage(avatarUrl),
              ),

              SizedBox(height: 15),

              Text(
                "YourName",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 5),

              Text(
                "UI Designer • Flutter Developer",
                style: TextStyle(color: Colors.grey),
              ),

              SizedBox(height: 20),
              Divider(color: Colors.white24),

              SizedBox(height: 15),

              // BIO SECTION
              Text(
                "About Me",
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 10),

              Text(
                "This is my custom social media app UI inspired by Discord. "
                    "I love designing clean black & white themes.",
                style: TextStyle(color: Colors.white70),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 20),

              // EXTRA CONTENT TO SHOW SCROLL
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text("Hobbies",
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold)),
                    SizedBox(height: 5),
                    Text("• Coding\n• UI Design\n• Gaming\n• Music",
                        style: TextStyle(color: Colors.white70)),
                  ],
                ),
              ),

              SizedBox(height: 20),

              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text("Contact",
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold)),
                    SizedBox(height: 5),
                    Text("email@example.com",
                        style: TextStyle(color: Colors.white70)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}