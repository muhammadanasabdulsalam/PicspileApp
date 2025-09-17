import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:picspileapp/view/auth_view/password_screen.dart';
import 'package:picspileapp/widgets/button_component.dart';
import 'package:picspileapp/widgets/textformfield_component.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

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
            child: Text(
              'Chose username',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          Text(
            'You can always change it later.',
            style: TextStyle(color: Colors.grey),
          ),
          SizedBox(height: 60),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: textformfieldComponent(hintText: 'Username'),
          ),
          SizedBox(height: 15),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: ButtonComponent(
              text: 'Next',
              ontab: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PasswordScreen()),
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
