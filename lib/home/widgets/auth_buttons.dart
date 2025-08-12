import 'package:flutter/material.dart';
class AuthButtons extends StatelessWidget {
  String text;
  final void Function()? onTap;
   AuthButtons({super.key, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 200,
        height: 40,
        decoration: BoxDecoration(
          color: Color(0xFF012626),
          borderRadius: BorderRadius.circular(20),
      
        ),
        child: Center(child: Text(text,style: TextStyle(color: Colors.white),)),
      ),
    );
  }
}
