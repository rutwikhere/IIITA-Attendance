import '../models/student.dart';

List<Student> demoStudents = List.generate(10, (index) {
  int roll = 4001 + index;
  return Student(
    rollNumber: 'IIB2024$roll',
    name: 'Student $index',
    attendancePercentage: 100,
    isPresent: true,
  );
});
