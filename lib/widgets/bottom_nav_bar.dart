import 'package:flutter/material.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  final String screenType; // "dashboard", "attendance", etc.

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.screenType,
  });

  @override
  Widget build(BuildContext context) {
    List<BottomNavigationBarItem> items;

    if (screenType == "attendance") {
      items = const [
        BottomNavigationBarItem(
          icon: Icon(Icons.check_circle),
          label: "Attendance",
        ),
        BottomNavigationBarItem(icon: Icon(Icons.people), label: "People"),
      ];
    } else {
      items = const [
        BottomNavigationBarItem(
          icon: Icon(Icons.dashboard),
          label: "Dashboard",
        ),
        BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: "Stats"),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
      ];
    }

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            offset: const Offset(0, -1), // shadow above
            blurRadius: 6,
          ),
        ],
      ),
      child: BottomNavigationBar(
        backgroundColor: Colors.white,
        currentIndex: currentIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        elevation: 0, // no default elevation since we use custom shadow
        onTap: onTap,
        items: items,
      ),
    );
  }
}
