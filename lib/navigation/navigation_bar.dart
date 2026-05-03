import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../pages/library/library_page.dart';

class MyNavigationBar extends StatefulWidget {
  const MyNavigationBar({super.key});

  @override
  _MyNavigationBarState createState() => _MyNavigationBarState();
}

class _MyNavigationBarState extends State<MyNavigationBar> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    LibraryPage(),
    Center(child: Text("Now Playing")),
    Center(child: Text("Playlists")),
    Center(child: Text("Settings")),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,

        type: BottomNavigationBarType.fixed,
        showUnselectedLabels: true,
        showSelectedLabels: true,



        items: [
          BottomNavigationBarItem(
            icon: Icon(LucideIcons.squareLibrary),
            label: 'Library',
          ),
          BottomNavigationBarItem(
            icon: Icon(LucideIcons.audioLines),
            label: 'Now Playing',
          ),
          BottomNavigationBarItem(
            icon: Icon(LucideIcons.listMusic),
            label: 'Playlists',
          ),
          BottomNavigationBarItem(
            icon: Icon(LucideIcons.settings2),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}