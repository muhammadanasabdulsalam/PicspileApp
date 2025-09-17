import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List data = [
      {'images': 'images/image 26.png'},
      {'images': 'images/image 28.png'},
      {'images': 'images/image 24.png'},
      {'images': 'images/image 25.png'},
      {'images': 'images/image 27.png'},
      {'images': 'images/image 23.png'},
      {'images': 'images/image 31.png'},
      {'images': 'images/image 29.png'},
      {'images': 'images/image 30.png'},
    ];

    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 50),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: TextFormField(
              decoration: InputDecoration(
                hintText: 'Search',
                suffixIcon: Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey.withAlpha(300),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          SizedBox(height: 30),
          Stack(
            children: [
              Align(
                alignment: Alignment.center,
                child: Image.asset('images/image 22.png'),
              ),

              Align(
                alignment: Alignment.center,
                child: Padding(
                  padding: EdgeInsets.only(top: 50),
                  child: Icon(
                    Icons.play_arrow,
                    size: 90,
                    color: Colors.black.withValues(alpha: 0.7),
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: GridView.builder(
              itemCount: data.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
              ),
              itemBuilder: (context, index) {
                return Image.asset(data[index]['images']);
              },
            ),
          ),
        ],
      ),
    );
  }
}
