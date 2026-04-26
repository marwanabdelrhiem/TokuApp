import 'package:flutter/material.dart';
import 'package:test_app/screen/home_page.dart' show HomePage;
import 'package:test_app/screen/splash_page.dart';

void main() {
  runApp(const TokuApp());
}

class TokuApp extends StatelessWidget {
  const TokuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // اجعل نقطة البداية هي صفحة الـ Splash
      home: SplashPage(),
    );
  }
}