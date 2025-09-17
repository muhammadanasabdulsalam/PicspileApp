import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:picspileapp/view/auth_view/find_your_account_screen.dart';
import 'package:picspileapp/widgets/button_component.dart';
import 'package:picspileapp/widgets/textformfield_component.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,

      body: Column(
        children: [
          SizedBox(height: 100),
          Center(
            child: DefaultTextStyle(
              style: TextStyle(
                fontFamily: 'Rolest',
                fontSize: 100,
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

          SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: textformfieldComponent(
              hintText: 'Phone number,email address or username',
            ),
          ),

          SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: textformfieldComponent(hintText: 'Password'),
          ),
          SizedBox(height: 15),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: ButtonComponent(
              text: 'Login',
              ontab: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: Center(
                        child: Text(
                          'Cant find account',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      content: Text(
                        'we cant find an account with d.william. Try another phone number or email address, or if you don’t have an Picspile account, you can sign up.  ',
                        textAlign: TextAlign.center,

                        style: TextStyle(fontWeight: FontWeight.w400),
                      ),
                      actions: [
                        Center(
                          child: Column(
                            children: [
                              Divider(),

                              TextButton(
                                onPressed: () {},
                                child: Text('Try Again'),
                              ),
                              Divider(),
                              TextButton(
                                onPressed: () {},
                                child: Text('Sign up'),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                );
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(builder: (context) => PasswordScreen()),
                // );
              },
            ),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Forgotten your login details?'),
              Text(
                'Get help with logging in',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          SizedBox(height: 10),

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
          SizedBox(height: 15),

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
          SizedBox(height: 15),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Don’t have an account?'),

              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => FindYourAccountScreen(),
                    ),
                  );
                },

                child: Text(
                  'Sign up',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),

          SizedBox(height: 121),
          Divider(color: Colors.black),
          SizedBox(height: 10),
          Text('English (United Kingdom)'),
        ],
      ),
    );
  }
}
