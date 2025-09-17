import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:picspileapp/view/auth_view/access_acount_screen.dart';
import 'package:picspileapp/widgets/button_component.dart';
import 'package:picspileapp/widgets/textformfield_component.dart';

class FindYourAccountScreen extends StatelessWidget {
  const FindYourAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 15),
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
          SizedBox(height: 100),
          Text(
            'Find your Account',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 50),
            child: Text(
              'Enter your username or the email addressor phone number linked to your account.',
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: textformfieldComponent(hintText: 'Username'),
          ),
          SizedBox(height: 20),

          ButtonComponent(
            text: 'Find',
            ontab: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AccessAcountScreen()),
              );
            },
          ),
          SizedBox(height: 20),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Divider(color: Colors.black),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 1),
                  child: Text('OR'),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Divider(color: Colors.black),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.red),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset('images/Google logo.png'),
                ),
              ),

              SizedBox(width: 20),
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.red),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset('images/facebook-2 logo.png'),
                ),
              ),
            ],
          ),

          SizedBox(height: 210),
          Divider(color: Colors.black),
          SizedBox(height: 10),
          Text('English (United Kingdom)'),
        ],
      ),
    );
  }
}
