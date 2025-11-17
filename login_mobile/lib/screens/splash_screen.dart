import 'package:flutter/material.dart';
import 'package:login_mobile/screens/main_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // Navigate after 3 seconds safely
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return; // Ensure the widget is still in the tree
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MainScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // clean white background
      body: Center(
        child: Image.asset(
          "assets/images/loading.png",
          width: 300,
        ),
      ),
    );
  }
}