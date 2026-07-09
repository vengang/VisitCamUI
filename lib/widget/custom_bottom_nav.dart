import 'package:flutter/material.dart';
import 'package:visit_cambodia/view/explorePage.dart';
import 'package:visit_cambodia/view/homePage.dart';
import 'package:visit_cambodia/view/profilePage.dart';

class CustomBottomNav extends StatefulWidget {
  CustomBottomNav({super.key});

  @override
  State<CustomBottomNav> createState() => _CustomBottomNavState();
}

int _selectedIndex = 0;
List<Widget> Screen = [Homepage(), Explorepage(), Profilepage()];

class _CustomBottomNavState extends State<CustomBottomNav> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Screen[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (value) {
          setState(() {
            _selectedIndex = value;
          });
        },
        selectedItemColor: Colors.deepOrange,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.explore_outlined),
            label: 'Explore',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
