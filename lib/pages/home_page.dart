import 'package:flutter/material.dart';
import 'package:playground/components/bottom_navbar.dart';
import 'package:playground/pages/commute_page.dart';
import 'package:playground/pages/profile_page.dart';
import 'package:playground/pages/route_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  void onTapBotNavBar(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  final List<Widget> pages = [
    CommutePage(),
    RoutePage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selectedIndex],
      bottomNavigationBar: BottomNavbar(
        onClicked: onTapBotNavBar,
        selectedIndex: selectedIndex,
      ),
    );
  }
}