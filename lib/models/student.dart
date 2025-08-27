class Student {
  final String rollNumber;
  final String name;
  double attendancePercentage;
  bool isPresent;

  Student({
    required this.rollNumber,
    required this.name,
    this.attendancePercentage = 100,
    this.isPresent = true,
  });

  /// 🔹 Convert Student → Map (for Firestore / DB)
  Map<String, dynamic> toMap() {
    return {
      'rollNumber': rollNumber,
      'name': name,
      'attendancePercentage': attendancePercentage,
      'isPresent': isPresent,
    };
  }

  /// 🔹 Convert Map → Student
  factory Student.fromMap(Map<String, dynamic> map) {
    return Student(
      rollNumber: map['rollNumber'] ?? '',
      name: map['name'] ?? '',
      attendancePercentage: (map['attendancePercentage'] ?? 100).toDouble(),
      isPresent: map['isPresent'] ?? true,
    );
  }

  /// 🔹 Update attendance when marking present/absent
  void markAttendance(bool present, int totalSessions) {
    isPresent = present;
    // Simple calculation → could be refined
    if (totalSessions > 0) {
      attendancePercentage =
          (attendancePercentage * (totalSessions - 1) + (present ? 100 : 0)) /
          totalSessions;
    }
  }
}
