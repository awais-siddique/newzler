import 'package:flutter/material.dart';
import 'package:newzler/account.dart';
import 'package:newzler/searchscreen.dart';
import 'package:newzler/trendingscreen.dart';
import 'package:newzler/home.dart';
import 'package:newzler/videoscreen.dart';

class Nav extends StatefulWidget {
  const Nav({super.key});

  @override
  State<Nav> createState() => _NavState();
}

class _NavState extends State<Nav> {
  int _currentIndex = 0;
  bool _isBottomBarVisible = true; // Track visibility of BottomNavigationBar

  final List<Widget> _screens = [];

  @override
  void initState() {
    super.initState();
    _screens.addAll([
       Home(),
      TrendingScreen(
        onScroll: (isVisible) {
          setState(() {
            _isBottomBarVisible = isVisible; // Update visibility
          });
        },
      ),
       VideoScreen(),
      const SearchScreen(),
      const Account(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex], // Dynamically display selected tab
      bottomNavigationBar: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        height: _isBottomBarVisible ? 60 : 0, // Adjust height based on visibility
        child: Wrap(
          children: [
            BottomNavigationBar(
              currentIndex: _currentIndex,
              onTap: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              type: BottomNavigationBarType.fixed,
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
                BottomNavigationBarItem(icon: Icon(Icons.trending_up), label: 'Trending'),
                BottomNavigationBarItem(icon: Icon(Icons.video_library), label: 'Videos'),
                BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
                BottomNavigationBarItem(icon: Icon(Icons.more_horiz), label: 'More'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
