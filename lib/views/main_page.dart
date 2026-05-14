import 'package:flutter/material.dart';
import 'package:latres/views/home_page.dart';
import 'package:latres/views/profile_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currIndex = 0; 

  final List<Widget> _pages = [
    const HomePage(), 
    const ProfilePage()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currIndex,
        onTap: (index) => setState(() => _currIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home'
          ), 
          BottomNavigationBarItem(
            icon: Icon(Icons.people), 
            label: 'Profile'
          )
        ],
      ),
    );
  }
}