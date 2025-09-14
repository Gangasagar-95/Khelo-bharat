import 'package:flutter/material.dart';
import 'package:techtitans/Colors/app_colors.dart';
import 'package:techtitans/screen/leaderboard.dart';
import 'package:techtitans/screen/profile.dart';
import 'package:techtitans/screen/uploadperformance.dart';
import 'package:techtitans/screen/user_home.dart';

class Tabs extends StatefulWidget {
  const Tabs({super.key});

  @override
  State<Tabs> createState() => _TabsState();
}

class _TabsState extends State<Tabs> {
  int _selectedIndex = 0;
  final List<Widget> _Screens = [
    UserHome(),
    LeaderboardScreen(),
    UploadPerformanceScreenFull(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _Screens[_selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppColors.black,
        selectedIconTheme: IconThemeData(color: AppColors.white,),
        selectedItemColor:AppColors.white,
        selectedLabelStyle: TextStyle(fontWeight: FontWeight.w600),
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        unselectedItemColor: AppColors.grey,// const Color.fromARGB(255, 197, 156, 255),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.leaderboard),
            label: "Leaderboard",
          ),
          
         
          BottomNavigationBarItem(
            icon: Icon(Icons.add),
            label: 'Upload',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
