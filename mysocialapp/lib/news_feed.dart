import 'package:flutter/material.dart';
import 'dart:math';
import 'news_feed.dart';

class news_feed extends StatefulWidget {

  @override
  State<news_feed> createState() => _news_feedState();
}

class _news_feedState extends State<news_feed> {
  final List<String> images = List.generate(
    20,
        (index) => "https://picsum.photos/400/300?random=${Random().nextInt(1000)}",
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      color: Colors.black,
      child: Column(
        children: [

          Container(
            height: 60,
            alignment: Alignment.center,
            child: Text(
              "News Feed",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: images.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: EdgeInsets.all(10),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      images[index],
                      fit: BoxFit.cover,
                    ),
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