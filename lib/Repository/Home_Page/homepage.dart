import 'package:flutter/material.dart';
import 'package:validus_app/Repository/Home_Page/bottom_navigation_bar/bottom_nav_bar.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: BottomNavBar(),
    );
  }
}
