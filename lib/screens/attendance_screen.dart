import 'package:flutter/material.dart';
import '../models/student.dart';
import '../models/class_model.dart';
import '../widgets/bottom_nav_bar.dart';
import 'dashboard_screen.dart';
import 'people_screen.dart';

class AttendanceScreen extends StatefulWidget {
  final ClassModel classModel;
  const AttendanceScreen({super.key, required this.classModel});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  late List<Student> students;
  int _selectedIndex = 0;
  String searchQuery = "";

  @override
  void initState() {
    super.initState();

    // ✅ fallback demo students if empty
    students = widget.classModel.students.isNotEmpty
        ? widget.classModel.students
        : [
            Student(
              name: "Aditya 2024",
              rollNumber: "IIB2024001",
              isPresent: true,
            ),
            Student(
              name: "Riya 2024",
              rollNumber: "IIB2024002",
              isPresent: true,
            ),
            Student(
              name: "Aman 2024",
              rollNumber: "IIB2024003",
              isPresent: true,
            ),
            Student(
              name: "Sneha 2024",
              rollNumber: "IIB2024004",
              isPresent: true,
            ),
            Student(
              name: "Kunal 2024",
              rollNumber: "IIB2024005",
              isPresent: true,
            ),
            Student(
              name: "Pooja 2024",
              rollNumber: "IIB2024008",
              isPresent: true,
            ),
          ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    if (index == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => PeopleScreen(classModel: widget.classModel),
        ),
      );
    }
  }

  void _markAllPresent() {
    setState(() {
      for (var s in students) {
        s.isPresent = true;
      }
    });
  }

  void _markAllAbsent() {
    setState(() {
      for (var s in students) {
        s.isPresent = false;
      }
    });
  }

  void _saveAttendanceAsDraft() {
    setState(() {
      widget.classModel.drafts.add(
        AttendanceDraft(
          date: DateTime.now(),
          students: students
              .map(
                (s) => Student(
                  name: s.name,
                  rollNumber: s.rollNumber,
                  isPresent: s.isPresent,
                ),
              )
              .toList(),
        ),
      );
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Attendance saved as draft")));

    Navigator.pop(context);
  }

  void _submitAttendance() async {
    // Show loading spinner
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(Colors.blueAccent),
        ),
      ),
    );

    // Simulate saving delay
    await Future.delayed(const Duration(seconds: 2));

    // Close loading dialog
    Navigator.pop(context);

    // Navigate back to Dashboard and clear backstack
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const DashboardScreen()),
      (route) => false,
    );

    // ✅ Show success notification
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        backgroundColor: Colors.green.shade600,
        content: const Text(
          "✅ Attendance submitted successfully!",
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredStudents = students
        .where(
          (s) =>
              s.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
              s.rollNumber.toLowerCase().contains(searchQuery.toLowerCase()),
        )
        .toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0.5,
        title: const Text(
          "Mark Attendance",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
      ),
      body: Column(
        children: [
          // ✅ Class header
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.classModel.className,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "${widget.classModel.code} – Section ${widget.classModel.section}",
                  style: const TextStyle(color: Colors.black54, fontSize: 14),
                ),
                Text(
                  "${DateTime.now().toLocal()}".split(' ')[0],
                  style: const TextStyle(color: Colors.black54, fontSize: 13),
                ),
                const SizedBox(height: 12),

                // ✅ Buttons row
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _markAllPresent,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          elevation: 2,
                        ),
                        child: const Text(
                          "Mark All Present",
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _markAllAbsent,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          elevation: 2,
                        ),
                        child: const Text(
                          "Mark All Absent",
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                // ✅ Search bar
                TextField(
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search),
                    hintText: "Search by name or roll no...",
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 0,
                      horizontal: 16,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.grey),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.grey),
                    ),
                  ),
                  onChanged: (value) {
                    setState(() {
                      searchQuery = value;
                    });
                  },
                ),
              ],
            ),
          ),

          // ✅ Student list + Save button at bottom
          Expanded(
            child: ListView.builder(
              itemCount: filteredStudents.length + 1,
              itemBuilder: (context, index) {
                if (index == filteredStudents.length) {
                  // ✅ Save button
                  return Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 3,
                      ),
                      onPressed: _submitAttendance,
                      icon: const Icon(Icons.check_circle),
                      label: const Text(
                        "Submit Attendance",

                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  );
                }

                Student student = filteredStudents[index];
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      student.isPresent = !student.isPresent;
                    });
                  },
                  child: Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 3,
                    color: student.isPresent
                        ? Colors.green.shade50
                        : Colors.red.shade50,
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      title: Text(
                        student.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                      subtitle: Text(
                        student.rollNumber,
                        style: const TextStyle(
                          color: Colors.black54,
                          fontSize: 13,
                        ),
                      ),
                      trailing: const Text(
                        "100%",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        screenType: "attendance",
      ),
    );
  }
}
