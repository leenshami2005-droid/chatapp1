import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  CustomButton({super.key, required this.name, this.ontap});
  String name;
  VoidCallback? ontap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),

          color: Colors.white,
        ),
        width: double.infinity,
        height: 30,
        child: Center(child: Text(name)),
      ),
    );
  }
}
