import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:picspileapp/view/auth_view/login_screen.dart';

import 'package:picspileapp/widgets/button_component.dart';

class AccountCreatedScreen extends StatelessWidget {
  const AccountCreatedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 20),
          Center(
            child: DefaultTextStyle(
              style: TextStyle(
                fontFamily: 'Rolest',
                fontSize: 60,
                color: Colors.pink,
              ),
              child: AnimatedTextKit(
                //// delete this to avoid reptatiion of animation
                repeatForever: true,
                animatedTexts: [
                  TyperAnimatedText(
                    'Picspile',
                    speed: Duration(milliseconds: 100),
                  ),
                ],
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(top: 100),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 50),
              child: Text(
                'Welcome to Picspile, david.william',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
          ),

          SizedBox(height: 60),

          SizedBox(height: 15),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: ButtonComponent(
              text: 'Complete Sign-Up',
              ontab: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 20),
            child: Text('Add New Phone Number or Email Address'),
          ),
          SizedBox(height: 290),
          Divider(color: Colors.black),
          SizedBox(height: 10),
          Text('English (United Kingdom)'),
        ],
      ),
    );
  }
}
