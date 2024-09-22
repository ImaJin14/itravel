import 'package:flutter/material.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import '../book/bookscreen.dart';
import '../home/homescreen.dart';
import '../ichat/iChat.dart';
import '../profile/prof_main_screen.dart';
import '../ticket/ticketscreen.dart';

class BottomNavBar extends StatefulWidget {
  static const String id = "nav_bar";
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  final List<Widget> pages = [
    HomeScreen(key: const PageStorageKey(HomeScreen.id)),
    const BookingScreen(key: PageStorageKey(BookingScreen.id)),
    const iChat(key: PageStorageKey(iChat.id)),
    const MyTripsPage(key: PageStorageKey(MyTripsPage.id)),
    ProfileScreen(key: PageStorageKey(ProfileScreen.id)),
  ];

  final PageStorageBucket bucket = PageStorageBucket();

  int _selectedIndex = 0;

  Widget _bottomNavBar({required int selectedIndex}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: Colors.grey,
        unselectedItemColor: Colors.blueGrey,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: [
          _buildBottomNavItem(FluentIcons.home_24_regular, "Home"),
          _buildBottomNavItem(FluentIcons.search_24_regular, "Book"),
          _buildBottomNavItem(FluentIcons.chat_24_regular, "iChat"),
          _buildBottomNavItem(FluentIcons.ticket_diagonal_24_regular, "My Trips"),
          _buildBottomNavItem(FluentIcons.person_24_regular, "Profile"),
        ],
      ),
    );
  }

  BottomNavigationBarItem _buildBottomNavItem(IconData icon, String label) {
    return BottomNavigationBarItem(
      icon: Icon(icon),
      activeIcon: Icon(icon, color: Colors.blueAccent),
      label: label,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      bottomNavigationBar: _bottomNavBar(
        selectedIndex: _selectedIndex,
      ),
      body: PageStorage(
        bucket: bucket,
        child: pages[_selectedIndex],
      ),
    );
  }
}