import '../models/class_model.dart';
import '../models/student.dart';

final List<ClassModel> demoClasses = [
  ClassModel(
    className: "Data Structures",
    code: "CS201",
    section: "Section A",
    year: "Second Year",
    students: [],
    members: [], // 👈 added
    sessions: 0,
    createdAt: DateTime.now().subtract(const Duration(days: 3)),
  ),
  ClassModel(
    className: "Operating Systems",
    code: "CS301",
    section: "Section B",
    year: "Third Year",
    students: [],
    members: [], // 👈 added
    sessions: 0,
    createdAt: DateTime.now().subtract(const Duration(hours: 5)),
  ),
  ClassModel(
    className: "Database Systems",
    code: "CS401",
    section: "Section A",
    year: "Fourth Year",
    students: [],
    members: [], // 👈 added
    sessions: 0,
    createdAt: DateTime.now().subtract(const Duration(days: 2)),
  ),
];
