import 'package:flutter/material.dart';
import '../models/class_model.dart';
import '../demo_data/demo_classes.dart';

class PeopleScreen extends StatelessWidget {
  const PeopleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final classData = demoClasses.first; // for now, just show 1st class

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: const Text(
          "People",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "Faculty",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          _personTile("Dr. Rahul Sharma", "Faculty, IIITA", true),
          const SizedBox(height: 20),

          const Text(
            "Students",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),

          ...classData.students.map(
            (s) => _personTile(
              s.name,
              "Roll No: ${s.rollNumber}",
              false,
              trailing: "${s.attendancePercentage.toStringAsFixed(1)}%",
            ),
          ),
        ],
      ),
    );
  }

  Widget _personTile(
    String name,
    String subtitle,
    bool isFaculty, {
    String? trailing,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: isFaculty
              ? Colors.blue.shade100
              : Colors.green.shade100,
          child: Text(name[0]),
        ),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle),
        trailing: trailing != null
            ? Text(
                trailing,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.green,
                ),
              )
            : null,
      ),
    );
  }
}
