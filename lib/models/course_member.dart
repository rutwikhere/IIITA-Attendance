class CourseMember {
  final String name;
  final String email;
  final String role; // "Professor" | "Teaching Assistant"
  final String? phone; // 👈 optional, for TAs

  CourseMember({
    required this.name,
    required this.email,
    required this.role,
    this.phone,
  });
}
