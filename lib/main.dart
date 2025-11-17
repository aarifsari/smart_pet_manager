import 'package:flutter/material.dart';
import 'screens/home_page.dart';

void main() => runApp(const SmartPetApp());

class SmartPetApp extends StatelessWidget {
  const SmartPetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Pet Manager',
      theme: ThemeData(useMaterial3: false),
      home: const HomePage(),
    );
  }
}
