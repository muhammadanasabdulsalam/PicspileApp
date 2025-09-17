import 'package:flutter/material.dart';
import 'package:picspileapp/view/auth_view/login_screen.dart';
import 'package:picspileapp/view/auth_view/signup_screen.dart';
import 'package:picspileapp/view/user_view/bottom_navbar_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: SimpleBottomBar(),
    );
  }
}
