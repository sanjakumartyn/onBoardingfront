import 'package:flutter/material.dart';
import 'Screens/individual_signup_screen.dart';
import 'Screens/welcome.dart';
import 'Screens/login_screen.dart';
import 'Screens/AccountSelectionScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Enterprise User Onboarding',
      home: const LoginScreen(), // 👈 use your screen here
    );
  }
}





// Account selection widgets



