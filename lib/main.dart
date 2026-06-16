import 'package:flutter/material.dart';
import 'package:forms_app/screens/loging_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sistema',
      debugShowCheckedModeBanner: false,
      home: LoginScreen()
    );
  }
}