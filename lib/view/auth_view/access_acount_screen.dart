import 'package:flutter/material.dart';

class AccessAcountScreen extends StatelessWidget {
  const AccessAcountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.arrow_back),
        title: Text('Access your account'),
      ),
      body: Column(
        children: [
          Center(
            child: CircleAvatar(
              radius: 70,
              backgroundImage: AssetImage('images/image 3.png'),
            ),
          ),
          SizedBox(height: 10),
          Text(
            'David William',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
          ),
          Text(
            'david.william',
            style: TextStyle(fontSize: 20, color: Colors.grey),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Divider(),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Row(
              children: [
                Icon(Icons.email_outlined),
                SizedBox(width: 10),
                Text(
                  'Send an Email',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Divider(),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Row(
              children: [
                Icon(Icons.message_outlined),
                SizedBox(width: 10),
                Text(
                  'Send an Message',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Divider(),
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
