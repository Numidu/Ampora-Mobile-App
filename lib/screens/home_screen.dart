import 'package:electric_app/models/station.dart';
import 'package:electric_app/screens/ProfileScreen.dart';
import 'package:electric_app/screens/StationScreen.dart';

import 'package:electric_app/screens/TripPlannerScreen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final List<Widget> _screens = const [
    TripPlannerScreen(),
    Stationscreen(),
    Profilescreen(),
  ];

  void _onTap(int idx) {
    setState(() {
      _selectedIndex = idx;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: _screens[_selectedIndex]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onTap,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.map), label: 'Trip'),
          BottomNavigationBarItem(
              icon: Icon(Icons.ev_station), label: 'Stations'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
