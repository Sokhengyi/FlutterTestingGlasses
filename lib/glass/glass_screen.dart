import 'dart:ui';
import 'package:flutter/material.dart';

import 'g_calendar_screen.dart';
import 'g_goal_screen.dart';
import 'g_home_screen.dart';
import 'g_task_screen.dart';

class GlassScreen extends StatefulWidget {
  const GlassScreen({super.key});

  @override
  State<GlassScreen> createState() => _GlassScreenState();
}

class _GlassScreenState extends State<GlassScreen> {
  int _currentIndex = 0;

  // *** Dynamic navbar data ***
  final List<Map<String, dynamic>> navItems = [
    {
      "icon": Icons.home_filled,
      "label": "Home",
      "page": const GHomeScreen(),
    },
    {
      "icon": Icons.check_circle_outline,
      "label": "Check",
      "page": const TaskScreen(),
    },
    {
      "icon": Icons.calendar_month_outlined,
      "label": "Calendar",
      "page": const CalendarScreen(),
    },
    {
      "icon": Icons.track_changes_outlined,
      "label": "Goal",
      "page": const GoalScreen(),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A191E),

      body: Stack(
        children: [
          // Current page
          navItems[_currentIndex]["page"],

          // Navbar
          Positioned(
            left: 20,
            right: 20,
            bottom: 30,
            child: _buildGlassNavbar(),
          ),
        ],
      ),
    );
  }

  Widget _buildGlassNavbar() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(40),

      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 15,
          sigmaY: 15,
        ),

        child: Container(
          height: 80,

          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(50),

            border: Border.all(
              color: Colors.white.withOpacity(0.3),
            ),
          ),

          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,

            children: List.generate(
              navItems.length,
                  (index) {
                final isSelected = _currentIndex == index;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _currentIndex = index;
                    });
                  },

                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        navItems[index]["icon"],
                        color:
                        isSelected
                            ? Colors.white
                            : Colors.deepOrange,
                        size: 28,
                      ),

                      const SizedBox(height: 4),

                      Text(
                        navItems[index]["label"],
                        style: TextStyle(
                          color:
                          isSelected
                              ? Colors.white
                              : Colors.deepOrange,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}