import 'package:flutter/material.dart';
import 'package:validus_app/Repository/Registration/auth_choice_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Validus App",
      theme: ThemeData(primarySwatch: Colors.red),
      home: const AuthChoicePage(), // start here instead of HomePage
    );
  }
}
