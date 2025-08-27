import 'package:flutter/material.dart';
import '../models/class_model.dart';
import '../models/course_member.dart';
import '../widgets/bottom_nav_bar.dart';
import 'attendance_screen.dart';

class PeopleScreen extends StatefulWidget {
  final ClassModel classModel;

  const PeopleScreen({super.key, required this.classModel});

  @override
  State<PeopleScreen> createState() => _PeopleScreenState();
}

class _PeopleScreenState extends State<PeopleScreen> {
  int _currentIndex = 1; // 👈 People tab selected

  void _onNavTap(int index) {
    if (index == _currentIndex) return;

    if (index == 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => AttendanceScreen(classModel: widget.classModel),
        ),
      );
    }
  }

  void _showAddTADialog() {
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final phoneController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Add Teaching Assistant"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: "Name"),
              ),
              TextField(
                controller: emailController,
                decoration: const InputDecoration(labelText: "Email"),
              ),
              TextField(
                controller: phoneController,
                decoration: const InputDecoration(labelText: "Phone"),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                final newTA = CourseMember(
                  name: nameController.text.trim(),
                  email: emailController.text.trim(),
                  phone: phoneController.text.trim(),
                  role: "Teaching Assistant",
                );
                setState(() {
                  widget.classModel.members.add(newTA);
                });
                Navigator.pop(context);

                // 🚀 Later: send email invite here
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Invitation sent to ${newTA.email}")),
                );
              },
              child: const Text("Add"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final professor = widget.classModel.members
        .where((m) => m.role == "Professor")
        .toList();
    final assistants = widget.classModel.members
        .where((m) => m.role == "Teaching Assistant")
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("People"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0.5,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 📌 Course Info
          Text(
            widget.classModel.className,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Text(
            "${widget.classModel.code} – Section ${widget.classModel.section}",
            style: const TextStyle(color: Colors.black54),
          ),
          const SizedBox(height: 20),

          // 📌 Teachers & Assistants header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Teachers & Assistants",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              ElevatedButton.icon(
                onPressed: _showAddTADialog,
                icon: const Icon(Icons.add),
                label: const Text("Add TA"),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // 📌 Professor section
          ...professor.map(
            (p) => Card(
              child: ListTile(
                leading: const Icon(Icons.school, color: Colors.deepPurple),
                title: Text(p.name),
                subtitle: Text("${p.role} (You)"),
              ),
            ),
          ),

          // 📌 TAs section
          // 📌 TAs section
          ...assistants.map(
            (ta) => Card(
              child: ListTile(
                leading: const Icon(Icons.group, color: Colors.green),
                title: Text(ta.name),
                subtitle: Text("${ta.email}\n${ta.phone ?? ''}"),
                isThreeLine: true,
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    // Confirm before removing
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: const Text("Remove TA"),
                          content: Text(
                            "Are you sure you want to remove ${ta.name}?",
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text("Cancel"),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                setState(() {
                                  widget.classModel.members.remove(ta);
                                });
                                Navigator.pop(context);

                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text("${ta.name} removed as TA"),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color.fromARGB(
                                  255,
                                  251,
                                  113,
                                  103,
                                ),
                              ),
                              child: const Text("Remove"),
                            ),
                          ],
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: _onNavTap,
        screenType: "attendance",
      ),
    );
  }
}
