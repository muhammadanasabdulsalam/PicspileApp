import 'package:flutter/material.dart';

class ButtonComponent extends StatelessWidget {
  final String text;
  VoidCallback ontab;
  ButtonComponent({super.key, required this.text, required this.ontab});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontab,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xffFF00B8), Color(0xffFF0000)],
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        height: 50,
        width: 290,
        child: Center(
          child: Text(
            text,
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
