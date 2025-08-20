import 'package:flutter/material.dart';
import 'package:cropify/screens/splash_screen.dart';

void main() {
  runApp(const CropifyApp());
}

class CropifyApp extends StatelessWidget {
  const CropifyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cropify',
      theme: ThemeData(
        primarySwatch: Colors.green,
        useMaterial3: true,
      ),
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
} 