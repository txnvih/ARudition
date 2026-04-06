import 'package:flutter/material.dart';
import 'welcome.dart';
import 'loginscreen.dart';
import 'signup.dart';
import 'menu.dart'; // optional, in case you want to navigate to menu after login

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ARudition',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.indigo, fontFamily: 'Roboto'),
      initialRoute: '/',
      routes: {
        '/': (context) => const Welcome(),
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const Signup(),
        '/menu': (context) => const Menu(), // Optional, for subject menu page
      },
    );
  }
}
