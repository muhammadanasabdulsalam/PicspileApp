import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List data = [
      {'image': 'images/image 7.png'},
      {'image': 'images/image 8.png'},
      {'image': 'images/image 9.png'},
      {'image': 'images/image 10.png'},
      {'image': 'images/image 11.png'},
    ];

    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.radio_button_on_rounded),
        title: const Text(
          'Picspile',
          style: TextStyle(
            color: Colors.pink,
            fontFamily: 'Rolest',
            fontSize: 60,
          ),
        ),
        centerTitle: true,
        actions: const [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Icon(Icons.message),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              children: [
                Stack(
                  children: [
                    const CircleAvatar(
                      radius: 30,
                      backgroundImage: AssetImage('images/image 3.png'),
                    ),
                    Positioned(
                      top: 0,
                      right: 0,
                      child: Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.white),
                          shape: BoxShape.circle,
                          color: Colors.pink,
                        ),
                        child: const Icon(
                          Icons.add,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
                Expanded(
                  child: SizedBox(
                    height: 100,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: data.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 2),
                          child: CircleAvatar(
                            radius: 30,
                            backgroundImage: AssetImage(data[index]['image']),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),

            // ---------------- First Post ----------------
            Container(
              width: 330,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.white,
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(left: 10, top: 10),
                        child: CircleAvatar(
                          radius: 19,
                          backgroundImage: AssetImage('images/image 3.png'),
                        ),
                      ),
                      const SizedBox(width: 5),
                      Column(
                        children: const [
                          Text(
                            'David William',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            '3h. Los Angeles',
                            style: TextStyle(color: Color(0xff545454)),
                          ),
                        ],
                      ),
                      const SizedBox(width: 140),
                      const Icon(Icons.delete_outline_outlined),
                      const Icon(Icons.more_vert),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Container(
                    height: 202,
                    width: 315,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      image: const DecorationImage(
                        image: AssetImage('images/image 1.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 9),
                  const Padding(
                    padding: EdgeInsets.only(left: 10),
                    child: Row(
                      children: [
                        Icon(CupertinoIcons.heart_solid, color: Colors.pink),
                        SizedBox(width: 8),
                        Icon(CupertinoIcons.chat_bubble),
                        SizedBox(width: 8),
                        Icon(CupertinoIcons.paperplane),
                        SizedBox(width: 200),
                        Icon(CupertinoIcons.paperclip),
                      ],
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Padding(
                    padding: EdgeInsets.only(right: 217),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '450 likes',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'view all 112 comments',
                          style: TextStyle(fontSize: 10, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ---------------- Second Post ----------------
            Container(
              width: 330,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.white,
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(left: 10, top: 10),
                        child: CircleAvatar(
                          radius: 19,
                          backgroundImage: NetworkImage(
                            'https://images.immediate.co.uk/production/volatile/sites/3/2022/05/Eleven-Villain-5057459.jpg?quality=90&resize=620,414',
                          ),
                        ),
                      ),
                      const SizedBox(width: 5),
                      Column(
                        children: const [
                          Text(
                            'Eleven Hopper',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            '3h. Hawkins',
                            style: TextStyle(color: Color(0xff545454)),
                          ),
                        ],
                      ),
                      const SizedBox(width: 140),
                      const Icon(Icons.delete_outline_outlined),
                      const Icon(Icons.more_vert),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Container(
                    height: 202,
                    width: 315,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      image: const DecorationImage(
                        image: NetworkImage(
                          'https://dnm.nflximg.net/api/v6/2DuQlx0fM4wd1nzqm5BFBi6ILa8/AAAAQQSyYvPf2RJLD4YCptTUVv8AVUa-7ULAOW9095Gqdj-Ov876DhPc1COPbf-3vZZ4-_0VI4htFTTUQeQ-yVftvvxUcRUEyyFEIaChUgLX3hJAOQsiEWTxmheItH0dT1iDAefkEVL6GapivFwr5ygpzMfkxiI.jpg?r=16c',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 9),
                  const Padding(
                    padding: EdgeInsets.only(left: 10),
                    child: Row(
                      children: [
                        Icon(CupertinoIcons.heart_solid, color: Colors.pink),
                        SizedBox(width: 8),
                        Icon(CupertinoIcons.chat_bubble),
                        SizedBox(width: 8),
                        Icon(CupertinoIcons.paperplane),
                        SizedBox(width: 200),
                        Icon(CupertinoIcons.paperclip),
                      ],
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Padding(
                    padding: EdgeInsets.only(right: 217),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '4.5M likes',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'view all 112K comments',
                          style: TextStyle(fontSize: 10, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
