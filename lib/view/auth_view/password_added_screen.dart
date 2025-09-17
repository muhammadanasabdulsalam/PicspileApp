import 'package:animated_text_kit/animated_text_kit.dart';

import 'package:flutter/material.dart';
import 'package:picspileapp/view/auth_view/Account_created_screen.dart';

import 'package:picspileapp/widgets/button_component.dart';
import 'package:picspileapp/widgets/textformfield_component.dart';

class PasswordAddedScreen extends StatelessWidget {
  const PasswordAddedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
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
            child: Text(
              'Create a password',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              'For securiy, your password must be six characters or more.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
          ),
          SizedBox(height: 40),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: textformfieldComponent(
              hintText: 'Password',
              isPassword: true,
            ),
          ),
          SizedBox(height: 15),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: ButtonComponent(
              text: 'Next',
              ontab: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => AccountCreatedScreen(),
                  ),
                );
              },
            ),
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
