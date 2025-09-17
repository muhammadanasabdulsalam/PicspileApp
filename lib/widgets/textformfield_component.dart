import 'package:flutter/material.dart';

class textformfieldComponent extends StatefulWidget {
  final String hintText;
  bool isPassword;
  bool isObsecure;
  textformfieldComponent({
    super.key,
    required this.hintText,
    this.isPassword = false,
    this.isObsecure = false,
  });

  @override
  State<textformfieldComponent> createState() => _textformfieldComponentState();
}

class _textformfieldComponentState extends State<textformfieldComponent> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: widget.isObsecure,
      decoration: InputDecoration(
        hintText: widget.hintText,

        filled: true,

        fillColor: Colors.grey.withAlpha(300),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        suffixIcon: widget.isPassword == true
            ? GestureDetector(
                onTap: () {
                  setState(() {
                    widget.isObsecure = !widget.isObsecure;
                  });
                },
                child: Icon(Icons.remove_red_eye),
              )
            : SizedBox(),
      ),
    );
  }
}
