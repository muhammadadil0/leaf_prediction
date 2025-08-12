import 'package:flutter/material.dart';
class Helper extends StatelessWidget {
 
   const Helper({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      width: 200,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage('assets/images/logo.png'),fit: BoxFit.cover)
      ),
    );
  }
}