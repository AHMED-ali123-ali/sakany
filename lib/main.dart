import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(SakaniApp());
}

class SakaniApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'سكني - Sakani',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        primaryColor: Color(0xFF2196F3),
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Cairo', // Assuming Cairo font for Arabic
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: SplashScreen(),
    );
  }
}
