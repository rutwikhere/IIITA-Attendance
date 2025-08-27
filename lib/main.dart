import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'IIITA Attendance',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true, // ✅ enables Material 3 design
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(
            255,
            32,
            94,
            252,
          ), // ✅ choose your brand color
        ),
        scaffoldBackgroundColor: Colors.white, // ✅ clean background
      ),
      home: const LoginScreen(),
    );
  }
}
