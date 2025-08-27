import 'student.dart';
import 'course_member.dart';

class AttendanceDraft {
  final DateTime date;
  final List<Student> students;

  AttendanceDraft({required this.date, required this.students});
}

class ClassModel {
  final String className;
  final String code;
  final String section;
  final String year;
  final int sessions;
  final List<Student> students;
  final List<CourseMember> members; // 👈 NEW
  final DateTime createdAt;
  final List<AttendanceDraft> drafts;

  ClassModel({
    required this.className,
    required this.code,
    required this.section,
    required this.year,
    required this.students,
    required this.sessions,
    required this.members, // 👈 required
    DateTime? createdAt,
    List<AttendanceDraft>? drafts,
  }) : createdAt = createdAt ?? DateTime.now(),
       drafts = drafts ?? [];

  /// ✅ Average attendance across students
  double get averageAttendance {
    if (students.isEmpty) return 0;
    double total = students.fold(0, (sum, s) => sum + s.attendancePercentage);
    return total / students.length;
  }

  /// ✅ Demo data
  static ClassModel demo() {
    return ClassModel(
      className: "Introduction to Programming",
      code: "CS101",
      section: "A",
      year: "First Year",
      sessions: 12,
      students: [
        Student(
          rollNumber: "IIB2024001",
          name: "Aditya 2024",
          attendancePercentage: 90,
        ),
        Student(
          rollNumber: "IIB2024002",
          name: "Riya 2024",
          attendancePercentage: 85,
        ),
        Student(
          rollNumber: "IIB2024003",
          name: "Aman 2024",
          attendancePercentage: 70,
        ),
      ],
      members: [
        CourseMember(
          name: "Dr. Sharma",
          email: "sharma@iiita.ac.in",
          role: "Professor",
        ),
        CourseMember(
          name: "Arjun",
          email: "arjun@iiita.ac.in",
          role: "Teaching Assistant",
        ),
      ],
    );
  }
}
