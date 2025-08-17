class Course {
  final int id;
  final String title;
  final String category;
  final int lessons;
  final int progress;
  final bool isEnrolled;

  Course({
    required this.id,
    required this.title,
    required this.category,
    required this.lessons,
    required this.progress,
    required this.isEnrolled,
  });
}
