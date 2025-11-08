class User {
  final String name;
  final String jobTitle;
  final String email;
  final String phone;
  final List<String> skills;
  final List<String> education;
  final List<String> experience;

  User({
    required this.name,
    required this.jobTitle,
    required this.email,
    required this.phone,
    required this.skills,
    required this.education,
    required this.experience,
  });
}
