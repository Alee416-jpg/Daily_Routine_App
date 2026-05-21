import 'package:daily_routine/profile_screen.dart';
import 'package:daily_routine/routine_screen.dart';
import 'package:daily_routine/stats_screen.dart';
import 'package:flutter/material.dart';

class BottomNavigationScreen extends StatefulWidget {
  const BottomNavigationScreen({super.key});

  @override
  State<BottomNavigationScreen> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigationScreen> {
  List<Widget>Screens=[RoutineScreen(),StatsScreen(),ProfileScreen()];
  int currentPageIndex=1;
  @override
  Widget build(BuildContext context) {print("state is rendering");
    return  Scaffold(
      body :Screens[currentPageIndex],
      bottomNavigationBar: NavigationBar(
        animationDuration: Duration(milliseconds: 10000000000),
        indicatorColor: Colors.purple,
        selectedIndex: currentPageIndex,
    onDestinationSelected: (value){
          setState(() {
            currentPageIndex=value;
          });
    },
        destinations: [
        NavigationDestination(
          selectedIcon: Icon(Icons.event_note),
          icon: Icon(Icons.event_note_outlined),
          label: 'Routines',
        ),NavigationDestination(
          selectedIcon: Icon(Icons.leaderboard),
          icon: Icon(Icons.leaderboard_outlined),
          label: 'stats',
        ),NavigationDestination(
          selectedIcon: Icon(Icons.person_outline),
          icon: Icon(Icons.person_outline_outlined),
          label: 'Profile',
        ),
      ],),
    );
  }
}
