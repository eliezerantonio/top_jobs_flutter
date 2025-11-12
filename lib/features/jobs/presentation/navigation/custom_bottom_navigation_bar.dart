import 'package:flutter/material.dart';
import 'package:top_jobs_flutter/configs/theme/app_theme.dart';
import 'package:top_jobs_flutter/features/jobs/presentation/screens/home_screen/home_screen.dart';
import 'package:top_jobs_flutter/features/jobs/presentation/screens/profile_screen/profile_screen.dart';

class CustomBottomNavigationBar extends StatefulWidget {
  const CustomBottomNavigationBar({super.key});

  @override
  State<CustomBottomNavigationBar> createState() =>
      _CustomBottomNavigationBarState();
}

class _CustomBottomNavigationBarState extends State<CustomBottomNavigationBar> {
  final screens = [HomeScreen(), ProfileScreen()];
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: primaryColorDark,
        onTap:
            (value) => setState(() {
              currentIndex = value;
            }),
        currentIndex: currentIndex,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
