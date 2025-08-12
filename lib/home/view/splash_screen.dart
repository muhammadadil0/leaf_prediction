import 'package:flutter/material.dart';
import 'package:plant_prediction/core/constants/app_colors.dart';
import 'package:plant_prediction/home/widgets/auth_buttons.dart';
import 'package:plant_prediction/home/widgets/image_widget.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  double _opacity = 0.0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        _opacity = 1.0;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [backgroundColor1, backgroundColor2],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 20.0),
              child: AnimatedOpacity(
                opacity: _opacity,
                duration: Duration(seconds: 4),
                child: Helper(),
              ),
            ),
            AuthButtons(text: 'Login', onTap: () {}),
            SizedBox(height: 50),
            AuthButtons(text: 'Sign Up', onTap: () {}),
          ],
        ),
      ),
    );
  }
}
