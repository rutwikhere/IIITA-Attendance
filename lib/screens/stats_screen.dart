import 'package:flutter/material.dart';
import '../demo_data/demo_classes.dart'; // contains your demo class list
import '../models/class_model.dart';
import 'course_stats_screen.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: const Text(
          "Class Statistics",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: demoClasses.length, // list of courses
        itemBuilder: (context, index) {
          final ClassModel course = demoClasses[index];
          return Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              title: Text(
                course.className, // ✅ FIXED (was course.name)
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
              subtitle: Text(
                "${course.code} • ${course.section}",
                style: const TextStyle(color: Colors.black54, fontSize: 14),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 18),
              onTap: () {
                // go to course stats screen
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CourseStatsScreen(course: course),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
