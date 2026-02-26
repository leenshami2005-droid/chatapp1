import 'package:flutter/material.dart';

class custom_textformfield extends StatelessWidget {
  custom_textformfield({this.hint, this.onchanged, this.obscure = false});
  String? hint;
  Function(String)? onchanged;
  bool obscure = false;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obscure,
      validator: (data) {
        if (data!.isEmpty) {
          return "field is required";
        }
      },
      onChanged: onchanged,
      decoration: InputDecoration(
        hint: Text("$hint"),
        hintStyle: TextStyle(color: Colors.white),
        border: OutlineInputBorder(
          borderSide: BorderSide(
            color: const Color.fromARGB(255, 242, 248, 253),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
      ),
    );
  }
}
