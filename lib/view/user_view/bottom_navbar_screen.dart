import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:picspileapp/view/user_view/home_screens/camera_screen.dart';
import 'package:picspileapp/view/user_view/home_screens/home_screen.dart';
import 'package:picspileapp/view/user_view/home_screens/profile_details_screen.dart';
import 'package:picspileapp/view/user_view/home_screens/search_screen.dart';
import 'package:picspileapp/view/user_view/profile_screens/profile_colide_screen.dart';
import 'package:picspileapp/view/user_view/profile_screens/profile_expand_screen.dart';
import 'package:stylish_bottom_bar/stylish_bottom_bar.dart';

class SimpleBottomBar extends StatefulWidget {
  const SimpleBottomBar({super.key});

  @override
  State<SimpleBottomBar> createState() => _SimpleBottomBarState();
}

class _SimpleBottomBarState extends State<SimpleBottomBar> {
  int selected = 0;
  List Screens = [
    HomeScreen(),
    SearchScreen(),
    CameraScreen(),
    ProfilrColideScreen(),
    ProfileExpandScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Screens[selected],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.amber,
        unselectedItemColor: Colors.black,
        selectedItemColor: Colors.pink,
        items: [
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.home), label: ''),
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.globe), label: ''),
          BottomNavigationBarItem(
            icon: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.pink,
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Icon(Icons.add, color: Colors.white),
              ),
            ),
            label: '',
          ),
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.heart), label: ''),
          BottomNavigationBarItem(
            icon: CircleAvatar(
              backgroundImage: AssetImage('images/image 3.png'),
            ),
            label: '',
          ),
        ],
        currentIndex: selected,
        onTap: (value) {
          setState(() {
            selected = value;
          });
        },
      ),
    );
  }
}
