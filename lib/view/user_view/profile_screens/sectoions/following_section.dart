import 'package:flutter/material.dart';

class FollowingSection extends StatelessWidget {
  final List data = [
    {
      'name': 'Shaikh Ayesha',
      'title': 'Friends since 6 Feburary 2022',
      'image': 'images/image 7.png',
    },
    {
      'name': 'Priya Bhanushali',
      'title': 'Friends since 12 January 2022',
      'image': 'images/image 8.png',
    },
    {
      'name': 'Jade Will Em',
      'title': 'Friends since 3 Feburary 2021',
      'image': 'images/image 10.png',
    },
    {
      'name': 'Nisha Pd',
      'title': 'Friends since 20 june 2020',
      'image': 'images/image 9.png',
    },
    {
      'name': 'Shaikh Abdul',
      'title': 'Friends since 6 March 2022',
      'image': 'images/image 11 (3).png',
    },
    {
      'name': 'Captian Marvel',
      'title': 'Friends since 6 Feburary 2022',
      'image': 'images/image 27.png',
    },
  ];

  FollowingSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: data.length,
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(30),
            child: Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundImage: AssetImage(data[index]['image']),
                ),
                title: Text(
                  data[index]['name'],
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  data[index]['title'],
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
                trailing: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0xffFF00E5), Color(0xffFF0000)],
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),

                    child: Text(
                      'Following',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
