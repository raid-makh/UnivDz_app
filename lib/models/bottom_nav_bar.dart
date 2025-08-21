import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:univdz/screens/classements/classements.dart';
import 'package:univdz/screens/library/new_library.dart';
import 'package:univdz/screens/profile/profile.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int _selectedIndex = 0; // track active tab

  final List<Widget> _screens = const [
    NewLibrary(),
    NewLibrary(),
    Leaderboard(),
    Profile(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        // keep state of each screen
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        color: const Color.fromRGBO(12, 74, 255, 1),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
            child: GNav(
              selectedIndex: _selectedIndex,
              onTabChange: (value) {
                setState(() {
                  _selectedIndex = value;
                });
              },
              gap: 8,
              color: Colors.white,
              activeColor: Colors.white,
              backgroundColor: const Color.fromRGBO(12, 74, 255, 1),
              tabBackgroundColor: const Color.fromRGBO(63, 111, 255, 1),
              tabs: const [
                GButton(icon: Icons.library_add, text: "Library"),
                GButton(icon: Icons.favorite_outline, text: "Favorite"),
                GButton(icon: Icons.leaderboard_outlined, text: "Leaderboard"),
                GButton(icon: Icons.person_outline, text: "Profile"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
